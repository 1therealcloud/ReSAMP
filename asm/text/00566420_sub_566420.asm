.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _printf:near
extern aCarModelindexSl:byte
extern unk_b7cba8:byte
public sub_566420
public loc_566440
public loc_566469
public loc_56646b
public loc_56648d
public loc_566493
.text segment byte public use32 'CODE'
sub_566420:
push ebp
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
mov esi, dword ptr [ebp + 8]
test esi, esi
je short loc_566493
push ebx
mov ebx, esi
push edi
imul ebx, ebx, 0A18h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_566440:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub ebx, 0A18h
test cl, cl
js short loc_566469
mov eax, dword ptr [ebp]
add eax, ebx
je short loc_566469
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne short loc_566469
movsx edi, word ptr [eax + 022h]
jmp short loc_56646b
loc_566469:
xor edi, edi
loc_56646b:
mov eax, dword ptr [esi*4 + unk_b7cba8]
cmp edi, eax
je short loc_56648d
push edi
push eax
push esi
push offset aCarModelindexSl
call near ptr _printf
add esp, 010h
mov dword ptr [esi*4 + unk_b7cba8], edi
loc_56648d:
test esi, esi
jne short loc_566440
pop edi
pop ebx
loc_566493:
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
