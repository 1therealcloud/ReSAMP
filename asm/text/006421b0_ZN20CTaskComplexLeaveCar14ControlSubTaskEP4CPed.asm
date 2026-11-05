.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_641530:near
public _ZN20CTaskComplexLeaveCar14ControlSubTaskEP4CPed
public loc_6421c0
public loc_64221e
public loc_642241
.text segment byte public use32 'CODE'
_ZN20CTaskComplexLeaveCar14ControlSubTaskEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_6421c0
xor eax, eax
pop esi
ret 4
loc_6421c0:
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_64221e
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0330h
je short loc_64221e
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 032Eh
je short loc_64221e
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CEh
je short loc_64221e
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0D4h
je short loc_64221e
push edi
push 0330h
mov ecx, esi
call near ptr sub_641530
pop edi
pop esi
ret 4
loc_64221e:
mov al, byte ptr [esi + 018h]
test al, al
jne short loc_642241
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0329h
jne short loc_642241
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push edi
call dword ptr [edx + 018h]
loc_642241:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
