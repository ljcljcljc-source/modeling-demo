# 娴忚鍣ㄧ寤烘ā宸ュ叿 Demo - Windows 7/10 x64 绂荤嚎璇曠敤鍖?
## 浣跨敤鏂瑰紡

1. 灏?`modeling-demo-win7-x64.zip` 瑙ｅ帇鍒版湰鏈哄浐瀹氱洰褰曪紝寤鸿浣跨敤 `C:\modeling-demo`銆?2. 杩涘叆 `C:\modeling-demo\modeling-demo-win7-x64`銆?3. 鍙屽嚮 `start-system.bat`銆?4. 绯荤粺浼氳嚜鍔ㄥ惎鍔?PostgreSQL 鍜屽悗绔湇鍔★紝骞舵墦寮€娴忚鍣ㄣ€?5. 濡傛灉娴忚鍣ㄦ病鏈夎嚜鍔ㄦ墦寮€锛岃鏌ョ湅鍛戒护琛屾樉绀虹殑瀹為檯绔彛锛屾垨鎵撳紑 `runtime\server-port.txt`锛岃闂?`http://127.0.0.1:绔彛/index.html`銆?6. 璇曠敤缁撴潫鍚庡弻鍑?`stop-system.bat`銆?
## 绗笁鏂圭畻娉曟湇鍔¤仈璋冮厤缃?
1. 鎵撳紑 `config\application.yml`銆?2. 灏?`external-algorithms.enabled` 鏀逛负 `true`銆?3. 灏?`external-algorithms.base-url` 鏀逛负瀵规柟杞欢鍦板潃锛屼緥濡?`http://127.0.0.1:瀵规柟绔彛`銆?4. 濡傛灉瀵规柟鎺ュ彛璺緞涓嶅悓锛屽彧鏀瑰搴旂畻娉曚笅鐨?`path`銆?5. 淇濆瓨鍚庨噸鏂板弻鍑?`start-system.bat` 鍚姩绯荤粺銆?
## 绔彛绛栫暐

- 鍚庣榛樿浼樺厛浣跨敤 `8080`銆?- 濡傛灉 `8080` 琚崰鐢紝鍚姩鑴氭湰浼氳嚜鍔ㄥ皾璇?`8081` 鍒?`8120`銆?- 瀹為檯浣跨敤绔彛浼氬啓鍏?`runtime\server-port.txt`銆?- PostgreSQL 榛樿浣跨敤鏈満 `15432` 绔彛銆?
## 璇存槑

- 鏈寘鏄紨绀哄墠璇曚氦浠樺寘锛屼笉鏄渶缁堟寮忓畨瑁呭櫒銆?- 鏈寘涓嶄緷璧?Docker Desktop銆?- 鏈寘涓嶈姹傚畨瑁?Node.js銆丣DK銆丮aven 鎴?Vite銆?- 鏈寘宸插唴缃?Java 11 runtime 鍜?PostgreSQL 12 runtime銆?- 鏈寘浼氶鍒濆鍖?PostgreSQL 鏁版嵁鐩綍锛岀敤浜庤閬夸腑鏂?Windows 鐢ㄦ埛鍚嶈Е鍙戠殑 initdb UTF-8 缂栫爜闂銆?- 鏈寘榛樿浠?`app\web` 璇诲彇鍓嶇闈欐€佽祫婧愩€?- 鏈寘涓嶄氦浠樹緷璧?Cesium CDN / 鍦ㄧ嚎鍦板浘鐡︾墖鐨勭畻娉曟€佸娍棰勮椤碉紱鐜板満鑱旇皟浠ュ伐绋嬭鎯呬腑鐨?`璋冪敤绠楁硶` 鍏ュ彛涓哄噯銆?
## 鏃ュ織

- PostgreSQL 鏃ュ織锛歚logs\postgres.log`
- 鍚庣鏃ュ織锛歚logs\backend.log`
