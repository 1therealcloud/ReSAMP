.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager10ms_tagDescE:byte
extern unk_a9a8b8:byte
public _ZN11CTagManager13GetNearestTagERK7CVector
public loc_49d180
public loc_49d194
public loc_49d197
public loc_49d1c2
public loc_49d1c4
public loc_49d1c9
.text segment byte public use32 'CODE'
_ZN11CTagManager13GetNearestTagERK7CVector:
push ecx
mov ecx, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
push esi
or esi, 0FFFFFFFFh
test ecx, ecx
mov dword ptr [esp + 4], 07F7FFFFFh
je short loc_49d1c9
push edi
mov edi, dword ptr [esp + 010h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_49d180:
mov eax, dword ptr [ecx*8 + unk_a9a8b8]
mov edx, dword ptr [eax + 014h]
dec ecx
test edx, edx
je short loc_49d194
lea eax, [edx + 030h]
jmp short loc_49d197
loc_49d194:
add eax, 4
loc_49d197:
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_49d1c2
fstp dword ptr [esp + 8]
mov esi, ecx
jmp short loc_49d1c4
loc_49d1c2:
fstp st(0)
loc_49d1c4:
test ecx, ecx
jne short loc_49d180
pop edi
loc_49d1c9:
mov eax, dword ptr [esi*8 + _ZN11CTagManager10ms_tagDescE]
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
