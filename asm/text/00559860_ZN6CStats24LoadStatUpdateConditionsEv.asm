.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN6CStats11StatMessageE:byte
extern _ZN6CStats20TotalNumStatMessagesE:byte
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDSSFS:byte
extern aDataStatdisp_d:byte
extern aLessthan:byte
extern aMorethan:byte
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
public _ZN6CStats24LoadStatUpdateConditionsEv
public loc_5598d0
public loc_55992f
public loc_559947
public loc_559960
public loc_55997a
public loc_55998b
.text segment byte public use32 'CODE'
_ZN6CStats24LoadStatUpdateConditionsEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 078h
push ebx
push ebp
push esi
push edi
xor ebx, ebx
push offset gta_empty_string
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 018h], ebx
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aDataStatdisp_d
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push esi
mov dword ptr [esp + 030h], esi
mov dword ptr ds:[_ZN6CStats20TotalNumStatMessagesE], ebx
mov dword ptr [esp + 020h], ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 010h
cmp eax, ebx
je near ptr loc_55998b
mov ecx, 8
lea edx, [esp + 024h]
sub ecx, edx
mov ebp, offset _ZN6CStats11StatMessageE
mov dword ptr [esp + 01Ch], ecx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5598d0:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_55997a
db 03Ah,0CBh ; cmp cl, bl
je near ptr loc_55997a
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 01Ch]
push edx
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 044h]
push edx
lea ecx, [esp + 024h]
push ecx
push offset aDSSFS
push eax
call near ptr sscanf
mov dx, word ptr [esp + 030h]
add esp, 01Ch
mov edi, offset aLessthan
lea esi, [esp + 02Ch]
mov ecx, 9
xor eax, eax
repe cmpsb
mov word ptr [ebp], dx
mov byte ptr [ebp + 2], bl
jne short loc_55992f
mov byte ptr [ebp + 3], bl
jmp short loc_559947
loc_55992f:
mov edi, offset aMorethan
lea esi, [esp + 02Ch]
mov ecx, 9
xor edx, edx
repe cmpsb
jne short loc_559947
mov byte ptr [ebp + 3], 1
loc_559947:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ebp + 4], eax
lea eax, [esp + 024h]
lea edx, [ecx + ebp*1]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_559960:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_559960
mov ecx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 020h]
inc ecx
mov dword ptr [esp + 010h], ecx
add ebp, 010h
loc_55997a:
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
cmp eax, ebx
jne near ptr loc_5598d0
loc_55998b:
mov edx, dword ptr [esp + 010h]
push esi
mov dword ptr ds:[_ZN6CStats20TotalNumStatMessagesE], edx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
