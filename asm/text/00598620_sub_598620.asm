.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c10IsPtInsideEP5RwV3dfff:near
extern sub_598240:near
public sub_598620
public loc_598640
public loc_598652
public loc_598655
public loc_598665
public loc_59866e
public loc_598677
.text segment byte public use32 'CODE'
sub_598620:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
push ebx
call near ptr sub_598240
mov ebp, eax
test ebp, ebp
je short loc_59866e
xor esi, esi
lea edi, [ebp + 010h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_598640:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_598665
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_598652
add eax, 030h
jmp short loc_598655
loc_598652:
lea eax, [ebx + 4]
loc_598655:
push 0
push 0
push 0
push eax
call near ptr _ZN10Interior_c10IsPtInsideEP5RwV3dfff
test al, al
jne short loc_598677
loc_598665:
inc esi
add edi, 4
cmp esi, 8
jl short loc_598640
loc_59866e:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 4
loc_598677:
mov eax, dword ptr [ebp + esi*4 + 010h]
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
