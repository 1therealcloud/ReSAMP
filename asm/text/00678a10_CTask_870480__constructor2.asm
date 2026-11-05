.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_870480:byte
public CTask_870480__constructor2
public loc_678a2e
public loc_678a42
public loc_678a56
public loc_678a6a
public loc_678a71
public loc_678a80
.text segment byte public use32 'CODE'
CTask_870480__constructor2:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
cmp eax, 3
mov dword ptr [esi], offset __vt__CTask_870480
db 077h,04Ah ; ja 0x678a71
db 0FFh,024h,085h,080h,08Ah,067h,00h ; jmp dword ptr [eax*4 + 0x678a80]
loc_678a2e:
mov dword ptr [esi + 0Ch], 018h
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 4
loc_678a42:
mov dword ptr [esi + 0Ch], 01Ah
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 4
loc_678a56:
mov dword ptr [esi + 0Ch], 019h
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 4
loc_678a6a:
mov dword ptr [esi + 0Ch], 01Bh
loc_678a71:
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 4
db 08Bh,0FFh
loc_678a80:
dd offset loc_678a2e
db 056h,08Ah,067h,00h,042h,08Ah,067h,00h,06Ah,08Ah,067h,00h
.text ends
end
