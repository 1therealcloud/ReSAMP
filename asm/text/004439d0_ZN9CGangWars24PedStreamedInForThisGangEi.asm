.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GangPedsGrp:byte
extern unk_8e4cd0:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public _ZN9CGangWars24PedStreamedInForThisGangEi
public loc_443a00
public loc_443a18
public loc_443a1c
.text segment byte public use32 'CODE'
_ZN9CGangWars24PedStreamedInForThisGangEi:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
mov eax, dword ptr [eax*4 + GangPedsGrp]
push esi
movsx esi, word ptr [eax*2 + unk_c0ecc0]
xor edx, edx
test esi, esi
jle short loc_443a18
imul eax, eax, 02Ah
add eax, offset unk_c0f358
jmp short loc_443a00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_443a00:
movzx ecx, word ptr [eax]
lea ecx, [ecx + ecx*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
je short loc_443a1c
inc edx
add eax, 2
cmp edx, esi
jl short loc_443a00
loc_443a18:
xor al, al
pop esi
ret
loc_443a1c:
mov al, 1
pop esi
ret
.text ends
end
