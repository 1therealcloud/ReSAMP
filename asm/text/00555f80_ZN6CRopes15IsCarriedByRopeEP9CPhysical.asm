.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b76bd0:byte
extern unk_b78510:byte
public _ZN6CRopes15IsCarriedByRopeEP9CPhysical
public loc_555f90
public loc_555f9b
public loc_555fa7
public loc_555faa
.text segment byte public use32 'CODE'
_ZN6CRopes15IsCarriedByRopeEP9CPhysical:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_555fa7
mov eax, offset unk_b76bd0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_555f90:
mov dl, byte ptr [eax + 0Dh]
test dl, dl
je short loc_555f9b
cmp dword ptr [eax], ecx
je short loc_555faa
loc_555f9b:
add eax, 0328h
cmp eax, offset unk_b78510
jl short loc_555f90
loc_555fa7:
xor al, al
ret
loc_555faa:
mov al, 1
ret
db 090h,090h,090h
.text ends
end
