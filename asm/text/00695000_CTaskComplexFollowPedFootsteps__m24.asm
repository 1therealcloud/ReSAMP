.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_870c20:byte
public CTaskComplexFollowPedFootsteps__m24
public loc_695019
public loc_69502c
public loc_695038
public loc_69503b
public loc_69507e
.text segment byte public use32 'CODE'
CTaskComplexFollowPedFootsteps__m24:
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
jne short loc_695019
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx]
push edx
push 0516h
call dword ptr [eax + 02Ch]
ret 4
loc_695019:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_69502c
lea esi, [edi + 4]
loc_69502c:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_695038
add eax, 030h
jmp short loc_69503b
loc_695038:
lea eax, [edx + 4]
loc_69503b:
fld dword ptr [eax]
push edi
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_870c20]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_69507e
mov eax, dword ptr [ecx]
push 038Bh
call dword ptr [eax + 02Ch]
pop edi
pop esi
ret 4
loc_69507e:
mov edx, dword ptr [ecx]
push 0CBh
call dword ptr [edx + 02Ch]
pop edi
pop esi
ret 4
db 090h,090h,090h
.text ends
end
