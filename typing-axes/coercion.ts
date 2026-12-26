// tsc --strict の型検査は、2行目と3行目がエラーになるのが正しい
console.log(1 + "1");
console.log("3" * 4);
console.log(1000 - "100");
