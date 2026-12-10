-- Optional demo data. Load with one of:
--   mysql -u root -p bbms < database/sample-data.sql
--   docker exec -i bbms-mysql mysql -uroot -p12345 bbms < database/sample-data.sql
USE bbms;

INSERT IGNORE INTO donor VALUES
 (1, 'Rahim Uddin',   'Karim Uddin',       'Salma Begum',    '1995-03-14', '01711000001', 'Male',   'rahim@example.com',   'O+',  'Rajshahi',   'Kazla, Rajshahi'),
 (2, 'Nusrat Jahan',  'Abdul Jalil',       'Rokeya Khatun',  '1998-07-22', '01711000002', 'Female', 'nusrat@example.com',  'A+',  'Dhaka',      'Dhanmondi 27, Dhaka'),
 (3, 'Tanvir Hasan',  'Mizanur Rahman',    'Shirin Akter',   '1993-11-05', '01711000003', 'Male',   'tanvir@example.com',  'B+',  'Rajshahi',   'Binodpur, Rajshahi'),
 (4, 'Farhana Islam', 'Nurul Islam',       'Hasina Begum',   '2000-01-30', '01711000004', 'Female', 'farhana@example.com', 'AB+', 'Khulna',     'Sonadanga, Khulna'),
 (5, 'Sakib Ahmed',   'Jamal Ahmed',       'Parvin Akter',   '1997-09-18', '01711000005', 'Male',   'sakib@example.com',   'O-',  'Dhaka',      'Mirpur 10, Dhaka'),
 (6, 'Mim Akter',     'Habibur Rahman',    'Nasima Begum',   '1999-05-09', '01711000006', 'Female', 'mim@example.com',     'A-',  'Chittagong', 'Agrabad, Chittagong'),
 (7, 'Arif Hossain',  'Delwar Hossain',    'Kohinoor Begum', '1994-12-12', '01711000007', 'Male',   'arif@example.com',    'B-',  'Rajshahi',   'Talaimari, Rajshahi'),
 (8, 'Sadia Rahman',  'Mostafizur Rahman', 'Laily Begum',    '2001-04-25', '01711000008', 'Female', 'sadia@example.com',   'O+',  'Sylhet',     'Zindabazar, Sylhet');

UPDATE stock SET units = CASE bloodGroup
  WHEN 'A+'  THEN 12 WHEN 'A-'  THEN 4
  WHEN 'B+'  THEN 15 WHEN 'B-'  THEN 3
  WHEN 'O+'  THEN 20 WHEN 'O-'  THEN 5
  WHEN 'AB+' THEN 7  WHEN 'AB-' THEN 2
  ELSE units END;
