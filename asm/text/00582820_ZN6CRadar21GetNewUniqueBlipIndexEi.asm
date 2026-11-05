.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
public _ZN6CRadar21GetNewUniqueBlipIndexEi
public loc_58284a
.text segment byte public use32 'CODE'
_ZN6CRadar21GetNewUniqueBlipIndexEi:
mov edx, dword ptr [esp + 4]
lea eax, [edx + edx*4]
xor ecx, ecx
mov cx, word ptr [eax*8 + unk_ba8704]
db 066h,081h,0F9h,0FEh,0FFh ; cmp cx, 0xfffe
jae short loc_58284a
inc ecx
mov word ptr [eax*8 + unk_ba8704], cx
movzx eax, cx
shl eax, 010h
or eax, edx
ret
loc_58284a:
mov word ptr [eax*8 + unk_ba8704], 1
movzx eax, word ptr [eax*8 + unk_ba8704]
shl eax, 010h
or eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
