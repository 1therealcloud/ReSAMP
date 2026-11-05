.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CExternalScripts__findByScmIndex
public loc_470820
public loc_470838
.text segment byte public use32 'CODE'
_CExternalScripts__findByScmIndex:
mov dx, word ptr [esp + 4]
xor eax, eax
push esi
jmp short loc_470820
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_470820:
movsx esi, ax
shl esi, 5
cmp word ptr [esi + ecx*1 + 6], dx
je short loc_470838
inc eax
db 066h,03Dh,052h,00h ; cmp ax, 0x52
jl short loc_470820
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
loc_470838:
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
