.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones13ZoneInfoArrayE:byte
extern unk_ba37b4:byte
public CTheZones__SetZoneColorAndSomeFlag
.text segment byte public use32 'CODE'
CTheZones__SetZoneColorAndSomeFlag:
movzx eax, word ptr [esp + 4]
mov cl, byte ptr [esp + 8]
shl eax, 5
movzx eax, word ptr [eax + unk_ba37b4]
imul eax, eax, 011h
add eax, offset _ZN9CTheZones13ZoneInfoArrayE
mov dl, byte ptr [eax + 0Fh]
shl cl, 5
xor cl, dl
and cl, 060h
xor dl, cl
mov cl, byte ptr [esp + 010h]
mov byte ptr [eax + 0Fh], dl
mov dl, byte ptr [esp + 0Ch]
mov byte ptr [eax + 0Bh], dl
mov dl, byte ptr [esp + 014h]
mov byte ptr [eax + 0Ch], cl
mov byte ptr [eax + 0Dh], dl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
