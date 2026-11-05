.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_629080:near
extern unk_85a700:byte
public CTask_86D9F0__m28
public loc_62e415
public loc_62e458
public loc_62e477
public loc_62e483
public loc_62e486
public loc_62e4bc
public loc_62e4d7
public loc_62e4e6
public loc_62e4e9
public loc_62e51d
public loc_62e52b
.text segment byte public use32 'CODE'
CTask_86D9F0__m28:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov ebx, dword ptr [esi + 8]
jne short loc_62e415
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ebx]
push 0
push 0
push ecx
mov ecx, ebx
call dword ptr [eax + 018h]
pop esi
mov eax, ebx
pop ebx
ret 4
loc_62e415:
mov edx, dword ptr [ebx]
push edi
mov ecx, ebx
call dword ptr [edx + 010h]
sub eax, 03E8h
je near ptr loc_62e4bc
sub eax, 3
jne near ptr loc_62e52b
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_62e458
mov eax, dword ptr [esp + 010h]
push eax
push 03E8h
mov ecx, esi
call near ptr sub_629080
pop edi
pop esi
mov ebx, eax
pop ebx
ret 4
loc_62e458:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx + 058Ch]
test eax, eax
je near ptr loc_62e52b
mov eax, dword ptr [edx + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_62e477
lea ecx, [edx + 4]
loc_62e477:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_62e483
add eax, 030h
jmp short loc_62e486
loc_62e483:
lea eax, [edi + 4]
loc_62e486:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a700]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_62e52b
push edx
jmp short loc_62e51d
loc_62e4bc:
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_62e52b
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_62e4d7
lea edx, [edi + 4]
loc_62e4d7:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62e4e6
lea eax, [ecx + 030h]
jmp short loc_62e4e9
loc_62e4e6:
add eax, 4
loc_62e4e9:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a700]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_62e52b
push edi
loc_62e51d:
push 02BDh
mov ecx, esi
call near ptr sub_629080
mov ebx, eax
loc_62e52b:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
