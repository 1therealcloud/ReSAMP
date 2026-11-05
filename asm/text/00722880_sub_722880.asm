.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c7c6d4:byte
extern unk_c7f15a:byte
extern unk_c7f85a:byte
public sub_722880
public loc_722890
.text segment byte public use32 'CODE'
sub_722880:
mov eax, offset unk_c7f15a
xor ecx, ecx
mov dl, 0FFh
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_722890:
mov word ptr [eax - 2], 0101h
mov byte ptr [eax], cl
mov dword ptr [eax + 2], ecx
mov byte ptr [eax + 6], dl
mov byte ptr [eax + 7], dl
mov byte ptr [eax + 8], dl
mov byte ptr [eax + 9], dl
mov word ptr [eax + 0Ah], 0400h
mov word ptr [eax + 0Ch], 5
mov dword ptr [eax + 0Eh], ecx
mov dword ptr [eax + 012h], ecx
mov dword ptr [eax + 016h], ecx
mov dword ptr [eax + 01Ah], ecx
mov dword ptr [eax + 01Eh], ecx
mov dword ptr [eax + 022h], ecx
mov dword ptr [eax + 026h], 03E800000h
mov dword ptr [eax + 02Ah], 03F800000h
mov dword ptr [eax + 02Eh], ecx
mov dword ptr [eax + 032h], ecx
mov byte ptr [eax + 1], 1
add eax, 038h
cmp eax, offset unk_c7f85a
jl short loc_722890
mov dword ptr ds:[unk_c7c6d4], ecx
ret
db 090h,090h
.text ends
end
