.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6dcc8:byte
extern unk_b6eba8:byte
extern unk_b6ebb0:byte
extern unk_b6ebb2:byte
extern unk_b6ebb4:byte
extern unk_b6ebb8:byte
extern unk_b6ebbc:byte
extern unk_b6ebc0:byte
public _ZN11CAudioZones19RegisterAudioSphereEPcibffff
public loc_5081d5
.text segment byte public use32 'CODE'
_ZN11CAudioZones19RegisterAudioSphereEPcibffff:
mov eax, dword ptr ds:[unk_b6dcc8]
mov ecx, dword ptr [esp + 4]
imul eax, eax, 01Ch
push esi
lea esi, [eax + unk_b6eba8]
sub esi, ecx
loc_5081d5:
mov dl, byte ptr [ecx]
mov byte ptr [esi + ecx*1], dl
inc ecx
test dl, dl
jne short loc_5081d5
mov cx, word ptr [esp + 0Ch]
mov dl, byte ptr [esp + 010h]
mov word ptr [eax + unk_b6ebb0], cx
and dl, 1
movzx cx, dl
xor edx, edx
mov dx, word ptr [eax + unk_b6ebb2]
pop esi
and edx, 0FFFFFFFEh
or ecx, edx
mov edx, dword ptr [esp + 014h]
mov word ptr [eax + unk_b6ebb2], cx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + unk_b6ebb4], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + unk_b6ebb8], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + unk_b6ebbc], ecx
mov dword ptr [eax + unk_b6ebc0], edx
inc dword ptr ds:[unk_b6dcc8]
ret
db 090h,090h,090h,090h,090h
.text ends
end
