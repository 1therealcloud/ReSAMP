.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96eac0:byte
extern unk_96eac1:byte
extern unk_96eac2:byte
extern unk_96eac3:byte
extern unk_96eac4:byte
extern unk_96eac5:byte
extern unk_96ec40:byte
extern unk_96ec80:byte
extern unk_96ed80:byte
extern unk_96ee80:byte
extern unk_96ef80:byte
extern unk_96ef84:byte
public sub_450e90
.text segment byte public use32 'CODE'
sub_450e90:
mov ecx, dword ptr ds:[unk_96ef80]
fld dword ptr [esp + 8]
mov al, byte ptr [esp + 014h]
fstp dword ptr [ecx*4 + unk_96ee80]
mov dl, byte ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
mov byte ptr [ecx + unk_96ec40], al
fstp dword ptr [ecx*4 + unk_96ed80]
fld dword ptr [esp + 010h]
lea eax, [ecx + ecx*2]
shl eax, 1
fstp dword ptr [ecx*4 + unk_96ec80]
mov byte ptr [eax + unk_96eac0], dl
mov dl, byte ptr [esp + 01Ch]
mov byte ptr [eax + unk_96eac1], dl
mov dl, byte ptr [esp + 020h]
mov byte ptr [eax + unk_96eac2], dl
mov dl, byte ptr [esp + 024h]
mov byte ptr [eax + unk_96eac3], dl
mov dl, byte ptr [esp + 028h]
mov byte ptr [eax + unk_96eac4], dl
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [eax + unk_96eac5], dl
mov eax, dword ptr ds:[unk_96ef84]
add eax, 040h
mov word ptr [esp + 016h], cx
inc ecx
mov word ptr [esp + 014h], ax
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_96ef80], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
ret 02Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
