.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _sub_698EB0
public loc_698ec0
public loc_698ed3
public loc_698ed8
.text segment byte public use32 'CODE'
_sub_698EB0:
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 0Ch]
xor eax, eax
lea esi, [edi + 014h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_698ec0:
mov edx, dword ptr [esi]
cmp edx, ecx
je short loc_698ed3
test edx, edx
je short loc_698ed8
inc eax
add esi, 4
cmp eax, 2
jl short loc_698ec0
loc_698ed3:
pop edi
pop esi
ret 4
loc_698ed8:
lea eax, [edi + eax*4 + 014h]
pop edi
mov dword ptr [eax], ecx
pop esi
mov dword ptr [esp + 4], eax
jmp near ptr _ZN7CEntity17RegisterReferenceEPPS_
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
