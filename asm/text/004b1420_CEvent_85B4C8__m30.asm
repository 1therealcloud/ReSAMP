.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public CEvent_85B4C8__m30
public loc_4b145c
public loc_4b147a
.text segment byte public use32 'CODE'
CEvent_85B4C8__m30:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push edi
mov edi, ecx
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 8
je short loc_4b147a
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 9
je short loc_4b147a
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 05Dh
jne short loc_4b145c
fld dword ptr [edi + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_4b147a
loc_4b145c:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov esi, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
xor ecx, ecx
cmp eax, esi
setge cl
pop edi
mov al, cl
pop esi
ret 4
loc_4b147a:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
