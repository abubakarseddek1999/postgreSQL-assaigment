
1.PostgreSQL হলো একটি open-source relational database management system (RDBMS)।
এটি SQL (Structured Query Language) ব্যবহার করে ডেটা সংরক্ষণ, পরিচালনা করে।
এটি শক্তিশালী, scalable, এবং complex query, JSON data, indexingইত্যাদি advanced ফিচার সাপোর্ট করে।

2.Primary Key একটি টেবিলের প্রতিটি row কে আলাদা করে চিহ্নিত করতে ব্যবহৃত হয়।
এর মান unique
NULL হতে পারবে না
সাধারণত ID ফিল্ডকে Primary Key বানানো হয়।

Foreign Key Foreign Key হলো একটি কলাম যেটা অন্য একটি টেবিলের Primary Key কে রেফার করে।
এটি দুটি টেবিলের মধ্যে সম্পর্ক তৈরি করে

3.UPDATE স্টেটমেন্ট ব্যবহার করে টেবিলের ডেটা পরিবর্তন করা যায়।
 UPDATE table_name
SET column_name = new_value
WHERE condition; as like id =2

4.Schema মানে হলো একটা container যেটা ডেটা নিরাপদ এবং সহজে ম্যানেজ করার জন্য ব্যবহার হয়।
 বড় ডাটাবেসে অনেক টেবিল, ফাংশন থাকে। সবকিছু একসাথে রাখলে বিশৃঙ্খলা হয়।
 Schema ব্যবহার করে আলাদা আলাদা গ্রুপে ভাগ করা যায়।
 PostgreSQL-এ ডিফল্ট schema হলো public।

5.CHAR (fixed-length)বেশি জায়গা নষ্ট হতে পারে।
 অন্যদিকে VARCHAR ডেটার আসল দৈর্ঘ্য অনুযায়ী জায়গা নেয়। জায়গা সেভ হয়।