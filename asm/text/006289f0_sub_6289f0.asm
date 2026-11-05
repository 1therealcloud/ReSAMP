.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_858f9c:byte
public sub_6289f0
public loc_628a02
public loc_628a05
public loc_628a2a
public loc_628a2d
.text segment byte public use32 'CODE'
sub_6289f0:
push ebx
push esi
push edi
mov edi, dword ptr [ecx + 010h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_628a02
add eax, 030h
jmp short loc_628a05
loc_628a02:
lea eax, [edi + 4]
loc_628a05:
mov ebx, dword ptr [eax]
lea edx, [ecx + 014h]
mov esi, edx
mov dword ptr [esi], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 8], eax
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_628a2a
add eax, 030h
jmp short loc_628a2d
loc_628a2a:
lea eax, [esi + 4]
loc_628a2d:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
pop edi
pop esi
fld dword ptr [edx + 024h]
fadd dword ptr ds:[unk_858f9c]
pop ebx
fst dword ptr [ecx + 020h]
fstp dword ptr [ecx + 028h]
fchs
fpatan
fstp dword ptr [ecx + 024h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
