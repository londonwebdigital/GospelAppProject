import { readFile } from 'node:fs/promises';
import { initializeApp, applicationDefault } from 'firebase-admin/app';
import { getFirestore } from 'firebase-admin/firestore';

const projectId = 'bridge-demo';

initializeApp({
  credential: applicationDefault(),
  projectId,
});

const db = getFirestore();

db.settings({ ignoreUndefinedProperties: true });

async function loadJson(path) {
  const raw = await readFile(new URL(path, import.meta.url));
  return JSON.parse(raw.toString());
}

async function seedCollection(collection, docs) {
  const batch = db.batch();
  docs.forEach((doc, index) => {
    const id = doc.id || `${collection}-${index}`;
    const ref = db.collection(collection).doc(id);
    batch.set(ref, doc);
  });
  await batch.commit();
}

async function run() {
  const dailyMessages = await loadJson('../seed/dailyMessages.json');
  const paths = await loadJson('../seed/paths.json');
  const wisdom = await loadJson('../seed/wisdom.json');
  const appConfig = await loadJson('../seed/appConfig.json');

  await seedCollection('dailyMessages', dailyMessages);
  await seedCollection('paths', paths);
  await seedCollection('wisdom', wisdom);
  await db.collection('appConfig').doc('global').set(appConfig);

  // Seed path days as subcollection
  for (const path of paths) {
    if (path.days && path.days.length > 0) {
      for (const day of path.days) {
        await db.collection('paths').doc(path.id).collection('days').doc(`day-${day.day}`).set(day);
      }
    }
  }

  console.log('Seed complete.');
}

run().catch((error) => {
  console.error('Seed failed:', error);
  process.exit(1);
});
