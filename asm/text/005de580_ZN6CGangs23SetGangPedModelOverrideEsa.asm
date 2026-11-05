.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CGangs4GangE:byte
public _ZN6CGangs23SetGangPedModelOverrideEsa
.text segment byte public use32 'CODE'
_ZN6CGangs23SetGangPedModelOverrideEsa:
movsx eax, word ptr [esp + 4]
mov cl, byte ptr [esp + 8]
shl eax, 4
mov byte ptr [eax + _ZN6CGangs4GangE], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
