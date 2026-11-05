.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_883d70:byte
extern unk_883e70:byte
extern unk_883f70:byte
public sub_7e8dc0
public loc_7e8e08
public loc_7e8e3f
public loc_7e8e4a
public loc_7e8e52
.text segment byte public use32 'CODE'
sub_7e8dc0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov ecx, dword ptr [eax + 01698h]
mov edx, dword ptr [eax + 0169Ch]
mov word ptr [edx + ecx*2], si
mov edx, dword ptr [eax + 01690h]
mov edi, dword ptr [eax + 01698h]
mov ecx, dword ptr [esp + 014h]
mov byte ptr [edx + edi*1], cl
mov edi, dword ptr [eax + 01698h]
inc edi
test esi, esi
mov dword ptr [eax + 01698h], edi
jne short loc_7e8e08
inc word ptr [eax + ecx*4 + 08Ch]
jmp short loc_7e8e52
loc_7e8e08:
mov edx, dword ptr [eax + 016A8h]
inc edx
dec esi
mov dword ptr [eax + 016A8h], edx
xor edx, edx
mov dl, byte ptr [ecx + unk_883f70]
inc word ptr [eax + edx*4 + 0490h]
cmp esi, 0100h
lea ecx, [eax + edx*4 + 0490h]
jae short loc_7e8e3f
xor ecx, ecx
mov cl, byte ptr [esi + unk_883d70]
jmp short loc_7e8e4a
loc_7e8e3f:
shr esi, 7
xor ecx, ecx
mov cl, byte ptr [esi + unk_883e70]
loc_7e8e4a:
inc word ptr [eax + ecx*4 + 0980h]
loc_7e8e52:
mov ecx, dword ptr [eax + 01694h]
mov esi, dword ptr [eax + 01698h]
dec ecx
xor edx, edx
cmp esi, ecx
pop edi
sete dl
mov eax, edx
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
