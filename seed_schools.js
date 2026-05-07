import { createClient } from '@supabase/supabase-js';
import * as dotenv from 'dotenv';
dotenv.config();

const supabaseUrl = process.env.VITE_SUPABASE_URL || '';
const supabaseKey = process.env.VITE_SUPABASE_ANON_KEY || '';
const supabase = createClient(supabaseUrl, supabaseKey);

const schoolsData = [
  { name: '100 Level (Membership)', is_enrollment_active: true },
  { name: '200 Level (Spiritual Empowerment)', is_enrollment_active: true },
  { name: '300 Level (Strategic Intercession)', is_enrollment_active: true },
  { name: '400 Level (Leadership Development)', is_enrollment_active: true },
  { name: '500 Level (School of Deployment)', is_enrollment_active: true },
  { name: 'School of Marital Fulfilment', is_enrollment_active: false }
];

async function seed() {
  const { data: existing } = await supabase.from('schools').select('*');
  if (existing && existing.length > 0) {
    console.log('Schools already seeded');
    return;
  }
  const { error } = await supabase.from('schools').insert(schoolsData);
  console.log('Insert result:', error ? error.message : 'Success');
}
seed();
