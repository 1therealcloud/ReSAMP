.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern sub_699e20:near
public sub_69a450
public loc_69a470
public loc_69a495
public loc_69a49d
public loc_69a4a6
.text segment byte public use32 'CODE'
sub_69a450:
push edi
mov edi, ecx
mov eax, dword ptr [edi]
test eax, eax
jle short loc_69a4a6
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
lea esi, [edi + 4]
mov ebx, eax
jmp short loc_69a470
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_69a470:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 047Ch]
push 03E8h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_69a495
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_69a495
cmp dword ptr [eax + 0598h], ebp
je short loc_69a49d
loc_69a495:
mov dword ptr [esi], 0
dec dword ptr [edi]
loc_69a49d:
add esi, 4
dec ebx
jne short loc_69a470
pop esi
pop ebp
pop ebx
loc_69a4a6:
mov ecx, edi
call near ptr sub_699e20
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
