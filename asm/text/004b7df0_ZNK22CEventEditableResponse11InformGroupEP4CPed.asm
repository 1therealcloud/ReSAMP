.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern sub_4b7cd0:near
public _ZNK22CEventEditableResponse11InformGroupEP4CPed
public loc_4b7e32
public loc_4b7e3a
.text segment byte public use32 'CODE'
_ZNK22CEventEditableResponse11InformGroupEP4CPed:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
push ebx
mov esi, ecx
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov edi, eax
add esp, 4
test edi, edi
je short loc_4b7e3a
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
mov esi, eax
push esi
push edi
push ebx
mov word ptr [esi + 0Eh], 0C8h
mov byte ptr [esi + 0Ch], 0
call near ptr sub_4b7cd0
add esp, 0Ch
test al, al
jne short loc_4b7e32
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
loc_4b7e32:
pop edi
pop esi
mov al, 1
pop ebx
ret 4
loc_4b7e3a:
pop edi
pop esi
xor al, al
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
