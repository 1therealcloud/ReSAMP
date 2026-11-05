.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CHeli15SearchLightConeEi7CVectorS0_ffhhPS0_S1_S1_bffff:near
extern _ZN5CHeli16HeliSearchLightsE:byte
extern _ZN5CHeli20NumberOfSearchLightsE:byte
extern unk_c1c99c:byte
extern unk_c1c9a8:byte
extern unk_c1c9ac:byte
extern unk_c1c9b0:byte
extern unk_c1c9b4:byte
extern unk_c1c9b5:byte
extern unk_c1c9b8:byte
extern unk_c1c9c4:byte
extern unk_c1c9d0:byte
public _ZN5CHeli25RenderAllHeliSearchLightsEv
public loc_6c7c63
public loc_6c7d03
.text segment byte public use32 'CODE'
_ZN5CHeli25RenderAllHeliSearchLightsEv:
mov eax, dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE]
push ebx
xor bl, bl
test eax, eax
push esi
jbe near ptr loc_6c7d03
xor eax, eax
loc_6c7c63:
imul eax, eax, 04Ch
push 03F800000h
push 0
push 0
push 03D4CCCCDh
push 0
lea ecx, [eax + unk_c1c9d0]
push ecx
lea edx, [eax + unk_c1c9c4]
push edx
xor edx, edx
mov dl, byte ptr [eax + unk_c1c9b5]
lea ecx, [eax + unk_c1c9b8]
push ecx
xor ecx, ecx
mov cl, byte ptr [eax + unk_c1c9b4]
push edx
mov edx, dword ptr [eax + unk_c1c9ac]
push ecx
mov ecx, dword ptr [eax + unk_c1c9a8]
push edx
push ecx
lea edx, [eax + unk_c1c99c]
mov esi, dword ptr [edx]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], edx
lea ecx, [eax + _ZN5CHeli16HeliSearchLightsE]
mov esi, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [eax + unk_c1c9b0]
push edx
call near ptr _ZN5CHeli15SearchLightConeEi7CVectorS0_ffhhPS0_S1_S1_bffff
mov ecx, dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE]
add esp, 04Ch
inc bl
movzx eax, bl
cmp eax, ecx
jb near ptr loc_6c7c63
loc_6c7d03:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
