.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern sub_6837f0:near
public CTask_870724__m18
public loc_68480a
public loc_68481e
public loc_684822
public loc_684823
.text segment byte public use32 'CODE'
CTask_870724__m18:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 010h]
test eax, eax
je short loc_684823
push esi
mov esi, dword ptr [esp + 014h]
test esi, esi
je short loc_684822
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 024h]
test al, al
je short loc_684822
mov edx, dword ptr [esi]
push ebx
mov bl, byte ptr [esi + 0Ch]
mov ecx, esi
mov byte ptr [esi + 0Ch], 0
call dword ptr [edx + 4]
cmp eax, 9
je short loc_68480a
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 01Fh
je short loc_68480a
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 0Fh
jne short loc_68481e
loc_68480a:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [eax + 047Ch]
push 0
push esi
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
loc_68481e:
mov byte ptr [esi + 0Ch], bl
pop ebx
loc_684822:
pop esi
loc_684823:
mov ecx, dword ptr [esp + 8]
push ecx
mov ecx, edi
call near ptr sub_6837f0
mov al, 1
pop edi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
