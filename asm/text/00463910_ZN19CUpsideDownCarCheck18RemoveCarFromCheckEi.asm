.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CUpsideDownCarCheck18RemoveCarFromCheckEi
public loc_46391c
public loc_46392d
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck18RemoveCarFromCheckEi:
mov edx, dword ptr [esp + 4]
mov eax, 6
lea esp, [esp]
loc_46391c:
cmp dword ptr [ecx], edx
jne short loc_46392d
mov dword ptr [ecx], 0FFFFFFFFh
mov dword ptr [ecx + 4], 0
loc_46392d:
add ecx, 8
dec eax
jne short loc_46391c
ret 4
db 0EBh,0D5h ; jmp 0x46390d
pop ds
sbb dword ptr [eax - 06F6F6F70h], edx
nop
.text ends
end
