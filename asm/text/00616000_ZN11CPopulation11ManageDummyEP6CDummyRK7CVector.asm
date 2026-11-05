.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_SAMSITE:byte
extern MI_SAMSITE2:byte
extern _ZN11CPopulation19ConvertToRealObjectEP12CDummyObject:near
extern _ZN5CGame8currAreaE:byte
extern unk_858a14:byte
extern unk_859a98:byte
public _ZN11CPopulation11ManageDummyEP6CDummyRK7CVector
public loc_61601a
public loc_61602d
public loc_616030
public loc_61607e
public loc_616084
public loc_616098
.text segment byte public use32 'CODE'
_ZN11CPopulation11ManageDummyEP6CDummyRK7CVector:
mov edx, dword ptr [esp + 4]
mov al, byte ptr [edx + 02Fh]
push esi
mov esi, dword ptr ds:[_ZN5CGame8currAreaE]
movzx ecx, al
cmp ecx, esi
pop esi
je short loc_61601a
cmp al, 0Dh
jne short loc_616098
loc_61601a:
mov al, byte ptr [edx + 01Ch]
test al, al
jns short loc_616098
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_61602d
add eax, 030h
jmp short loc_616030
loc_61602d:
lea eax, [edx + 4]
loc_616030:
mov ecx, dword ptr [esp + 8]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
movsx eax, word ptr [edx + 022h]
fsub dword ptr [ecx + 8]
movzx ecx, word ptr ds:[MI_SAMSITE]
fld st(0)
fmul st(0), st(1)
cmp eax, ecx
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
je short loc_61607e
movzx ecx, word ptr ds:[MI_SAMSITE2]
cmp eax, ecx
je short loc_61607e
fld dword ptr ds:[unk_858a14]
jmp short loc_616084
loc_61607e:
fld dword ptr ds:[unk_859a98]
loc_616084:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_616098
push edx
call near ptr _ZN11CPopulation19ConvertToRealObjectEP12CDummyObject
pop ecx
loc_616098:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
