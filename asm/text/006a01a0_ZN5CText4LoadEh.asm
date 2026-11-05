.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern TheText:byte
extern _Z14GxtCharToAsciiPch:near
extern _ZN12CMenuManager25CheckMissionPackValidMenuEv:near
extern _ZN19CMissionTextOffsets4LoadEjiPji:near
extern _ZN5CData4LoadEjiPjh:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN5CText19LoadMissionPackTextEv:near
extern _ZN5CText3GetEPKc:near
extern _ZN5CText6UnloadEh:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CKeyArray4LoadEjiPjh:near
extern aAmerican_gxt:byte
extern aCderror:byte
extern aFrench_gxt:byte
extern aGerman_gxt:byte
extern aItalian_gxt:byte
extern aSpanish_gxt:byte
extern aTabl:byte
extern aTdat:byte
extern aText_1:byte
extern aTkey:byte
extern gta_empty_string:byte
extern mode:byte
extern sprintf:near
extern strncmp:near
extern unk_ba67cc:byte
public _ZN5CText4LoadEh
public loc_6a01de
public loc_6a01ea
public loc_6a01f1
public loc_6a01fd
public loc_6a0209
public loc_6a020e
public loc_6a0213
public loc_6a021b
public loc_6a0251
public loc_6a0255
public loc_6a0269
public loc_6a0270
public loc_6a0298
public loc_6a02e4
public loc_6a031d
public loc_6a0357
public loc_6a0365
public loc_6a0387
public loc_6a0395
public loc_6a03a2
public loc_6a03d0
public loc_6a0403
public loc_6a0438
public loc_6a043f
public loc_6a0448
.text segment byte public use32 'CODE'
_ZN5CText4LoadEh:
sub esp, 028h
mov eax, dword ptr [esp + 02Ch]
push esi
mov esi, ecx
push eax
mov byte ptr [esp + 8], 0
mov byte ptr [esp + 9], 0
mov byte ptr [esi + 021h], 0
call near ptr _ZN5CText6UnloadEh
push offset aText_1
call near ptr _ZN8CFileMgr6SetDirEPKc
movsx eax, byte ptr ds:[unk_ba67cc]
add esp, 4
cmp eax, 4
db 077h,044h ; ja 0x6a021b
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6a0448]
dd offset loc_6a0448
loc_6a01de:
push offset aAmerican_gxt
lea ecx, [esp + 01Ch]
push ecx
jmp short loc_6a0213
loc_6a01ea:
push offset aFrench_gxt
jmp short loc_6a020e
loc_6a01f1:
push offset aGerman_gxt
lea eax, [esp + 01Ch]
push eax
jmp short loc_6a0213
loc_6a01fd:
push offset aItalian_gxt
lea ecx, [esp + 01Ch]
push ecx
jmp short loc_6a0213
loc_6a0209:
push offset aSpanish_gxt
loc_6a020e:
lea edx, [esp + 01Ch]
push edx
loc_6a0213:
call near ptr sprintf
add esp, 8
loc_6a021b:
push ebx
push ebp
push edi
lea eax, [esp + 024h]
push offset mode
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push 2
lea ecx, [esp + 020h]
mov edi, eax
push ecx
push edi
call near ptr _ZN8CFileMgr4ReadEiPci
push 2
lea edx, [esp + 02Ch]
push edx
push edi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 020h
mov ebx, 4
loc_6a0251:
mov dword ptr [esp + 018h], ebx
loc_6a0255:
mov al, byte ptr [esp + 010h]
test al, al
je short loc_6a0269
mov al, byte ptr [esp + 011h]
test al, al
jne near ptr loc_6a0387
loc_6a0269:
xor ebp, ebp
jmp short loc_6a0270
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a0270:
push 1
lea eax, [esp + 016h]
push eax
push edi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
cmp eax, 1
jne short loc_6a0298
mov dl, byte ptr [esp + 012h]
movzx ecx, bp
inc ebx
inc ebp
cmp bp, 8
mov byte ptr [esp + ecx*1 + 01Ch], dl
jb short loc_6a0270
loc_6a0298:
mov eax, dword ptr [esp + 020h]
test eax, eax
mov dword ptr [esp + 018h], ebx
je short loc_6a0255
push 4
lea eax, [esp + 020h]
push offset aTabl
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_6a02e4
mov edx, dword ptr [esp + 020h]
push 058000h
lea ecx, [esp + 01Ch]
push ecx
push edi
push edx
lea ecx, [esi + 012Ch]
call near ptr _ZN19CMissionTextOffsets4LoadEjiPji
mov ebx, dword ptr [esp + 018h]
mov byte ptr [esi + 021h], 1
jmp near ptr loc_6a0255
loc_6a02e4:
push 4
lea eax, [esp + 020h]
push offset aTkey
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_6a031d
mov edx, dword ptr [esp + 020h]
push eax
lea ecx, [esp + 01Ch]
push ecx
push edi
push edx
mov ecx, esi
call near ptr _ZN9CKeyArray4LoadEjiPjh
mov ebx, dword ptr [esp + 018h]
mov byte ptr [esp + 010h], 1
jmp near ptr loc_6a0255
loc_6a031d:
push 4
lea eax, [esp + 020h]
push offset aTdat
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_6a0357
mov edx, dword ptr [esp + 020h]
push eax
lea ecx, [esp + 01Ch]
push ecx
push edi
push edx
lea ecx, [esi + 8]
call near ptr _ZN5CData4LoadEjiPjh
mov ebx, dword ptr [esp + 018h]
mov byte ptr [esp + 011h], 1
jmp near ptr loc_6a0255
loc_6a0357:
mov eax, dword ptr [esp + 020h]
xor ebp, ebp
test eax, eax
jbe near ptr loc_6a0255
loc_6a0365:
push 1
lea eax, [esp + 017h]
push eax
push edi
call near ptr _ZN8CFileMgr4ReadEiPci
mov eax, dword ptr [esp + 02Ch]
add esp, 0Ch
inc ebx
inc ebp
movzx ecx, bp
cmp ecx, eax
jb short loc_6a0365
jmp near ptr loc_6a0251
loc_6a0387:
mov ebx, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi]
xor ecx, ecx
test ebx, ebx
jbe short loc_6a03a2
loc_6a0395:
add dword ptr [eax], edx
mov ebx, dword ptr [esi + 4]
inc ecx
add eax, 8
cmp ecx, ebx
jb short loc_6a0395
loc_6a03a2:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
push 0
push offset aCderror
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
add esp, 8
pop edi
pop ebp
lea edx, [esi + 02Ch]
pop ebx
jmp short loc_6a03d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a03d0:
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx], cl
inc edx
test cl, cl
jne short loc_6a03d0
push offset gta_empty_string
mov byte ptr [esi + 022h], 1
call near ptr _ZN8CFileMgr6SetDirEPKc
mov al, byte ptr [esp + 034h]
add esp, 4
test al, al
jne short loc_6a043f
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
je short loc_6a043f
mov al, byte ptr [esi + 023h]
test al, al
jne short loc_6a043f
loc_6a0403:
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
jbe short loc_6a043f
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager25CheckMissionPackValidMenuEv
test al, al
je short loc_6a0438
call near ptr _ZN6CTimer7SuspendEv
mov ecx, esi
call near ptr _ZN5CText19LoadMissionPackTextEv
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
call near ptr _ZN6CTimer6ResumeEv
loc_6a0438:
mov al, byte ptr [esi + 023h]
test al, al
je short loc_6a0403
loc_6a043f:
pop esi
add esp, 028h
ret 4
mov edi, edi
loc_6a0448:
dd offset loc_6a01de
dd offset loc_6a01ea
dd offset loc_6a01f1
dd offset loc_6a01fd
dd offset loc_6a0209
nop
nop
nop
nop
.text ends
end
