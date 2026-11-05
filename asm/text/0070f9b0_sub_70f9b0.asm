.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _ZN4Fx_c12GetFxQualityEv:near
extern g_fx:byte
public sub_70f9b0
public loc_70f9d2
public loc_70f9d4
.text segment byte public use32 'CODE'
sub_70f9b0:
push ebx
mov ecx, offset g_fx
xor bl, bl
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jl short loc_70f9d2
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
cmp dword ptr [ecx + 014h], 020h
mov al, 1
jge short loc_70f9d4
loc_70f9d2:
mov al, bl
loc_70f9d4:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
