.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CKeyArray12BinarySearchEjP9CKeyEntryss:near
public _ZN9CKeyArray6SearchEPKcPh
public loc_6a0037
.text segment byte public use32 'CODE'
_ZN9CKeyArray6SearchEPKcPh:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov edx, dword ptr [esi]
xor ecx, ecx
mov cx, word ptr [esi + 4]
add esp, 4
dec cx
push ecx
push 0
push edx
push eax
mov ecx, esi
call near ptr _ZN9CKeyArray12BinarySearchEjP9CKeyEntryss
test eax, eax
pop esi
jne short loc_6a0037
mov eax, dword ptr [esp + 8]
mov byte ptr [eax], 0
xor eax, eax
ret 8
loc_6a0037:
mov ecx, dword ptr [esp + 8]
mov byte ptr [ecx], 1
mov eax, dword ptr [eax]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
