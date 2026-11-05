.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c403dc:byte
extern unk_c40430:byte
public _ZN8CShadows23StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb
public loc_707449
.text segment byte public use32 'CODE'
_ZN8CShadows23StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb:
push esi
mov si, word ptr ds:[unk_c403dc]
cmp si, 030h
jae near ptr loc_707449
mov cl, byte ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
movzx eax, si
imul eax, eax, 034h
add eax, offset unk_c40430
mov byte ptr [eax + 02Eh], cl
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 024h], edx
push edi
mov edi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 014h], edx
mov dx, word ptr [esp + 028h]
mov dword ptr [eax + 018h], ecx
mov cl, byte ptr [esp + 02Ch]
mov word ptr [eax + 02Ch], dx
mov dl, byte ptr [esp + 030h]
mov byte ptr [eax + 02Fh], cl
mov cl, byte ptr [esp + 034h]
mov byte ptr [eax + 030h], dl
mov edx, dword ptr [esp + 038h]
mov byte ptr [eax + 031h], cl
mov cl, byte ptr [esp + 048h]
mov dword ptr [eax + 01Ch], edx
mov dl, byte ptr [eax + 032h]
and cl, 1
and dl, 0FAh
shl cl, 2
or cl, dl
mov dl, byte ptr [esp + 03Ch]
and dl, 1
or cl, dl
mov edx, dword ptr [esp + 044h]
mov byte ptr [eax + 032h], cl
mov ecx, dword ptr [esp + 040h]
inc si
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 028h], edx
mov word ptr ds:[unk_c403dc], si
pop edi
loc_707449:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
