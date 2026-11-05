.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5929f0:near
public _ZN15InteriorGroup_c13CalcIsVisibleEv
public loc_595220
public loc_59523b
public loc_595240
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c13CalcIsVisibleEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 034h]
mov byte ptr [esi + 035h], al
mov al, byte ptr [esi + 0Fh]
push edi
xor edi, edi
test al, al
mov byte ptr [esi + 034h], 0
jle short loc_595240
push ebx
lea ebx, [esi + 010h]
jmp short loc_595220
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_595220:
mov ecx, dword ptr [ebx]
call near ptr sub_5929f0
test al, al
jne short loc_59523b
movsx ecx, byte ptr [esi + 0Fh]
inc edi
add ebx, 4
cmp edi, ecx
jl short loc_595220
pop ebx
pop edi
pop esi
ret
loc_59523b:
mov byte ptr [esi + 034h], 1
pop ebx
loc_595240:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
