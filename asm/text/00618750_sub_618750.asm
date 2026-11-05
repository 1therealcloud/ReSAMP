.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c10RemoveHeadEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern sub_618370:near
public sub_618750
public loc_6187ea
public loc_6187f1
.text segment byte public use32 'CODE'
sub_618750:
push ebx
push esi
push edi
mov edi, ecx
lea ebx, [edi + 0B0Ch]
mov ecx, ebx
call near ptr _ZN6List_c10RemoveHeadEv
mov esi, eax
test esi, esi
je near ptr loc_6187f1
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 044h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 040h]
push ecx
push edx
mov edx, dword ptr [esp + 03Ch]
push eax
mov eax, dword ptr [esp + 044h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 040h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr sub_618370
test al, al
push esi
je short loc_6187ea
lea ecx, [edi + 0B00h]
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov eax, esi
pop edi
pop esi
pop ebx
ret 03Ch
loc_6187ea:
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
loc_6187f1:
pop edi
pop esi
xor eax, eax
pop ebx
ret 03Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
