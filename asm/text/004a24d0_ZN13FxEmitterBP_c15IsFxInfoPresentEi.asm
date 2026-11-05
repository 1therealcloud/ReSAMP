.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13FxEmitterBP_c15IsFxInfoPresentEi
public loc_4a24e2
public loc_4a24f4
public loc_4a24fb
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c15IsFxInfoPresentEi:
mov edx, dword ptr [ecx + 02Ch]
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_4a24f4
mov ecx, dword ptr [ecx + 030h]
mov esi, dword ptr [esp + 0Ch]
loc_4a24e2:
mov edi, dword ptr [ecx]
movzx edi, word ptr [edi + 4]
cmp edi, esi
je short loc_4a24fb
inc eax
add ecx, 4
cmp eax, edx
jl short loc_4a24e2
loc_4a24f4:
pop edi
xor al, al
pop esi
ret 4
loc_4a24fb:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
