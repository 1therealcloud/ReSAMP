.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK4CPed8IsPlayerEv:near
public _ZN27CTaskComplexGotoDoorAndOpen14ControlSubTaskEP4CPed
public loc_66c20e
public loc_66c226
public loc_66c233
public loc_66c264
public loc_66c26b
.text segment byte public use32 'CODE'
_ZN27CTaskComplexGotoDoorAndOpen14ControlSubTaskEP4CPed:
push esi
mov esi, ecx
mov al, byte ptr [esi + 030h]
test al, al
push edi
je short loc_66c226
mov al, byte ptr [esi + 031h]
test al, al
je short loc_66c20e
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], eax
mov byte ptr [esi + 031h], 0
loc_66c20e:
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [esi + 02Ch]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
cmp edi, ecx
sbb al, al
inc al
test al, al
jne short loc_66c233
loc_66c226:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_66c26b
test byte ptr [esi + 034h], 1
je short loc_66c26b
loc_66c233:
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_66c26b
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_66c264
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
or byte ptr [eax + 010Eh], 8
loc_66c264:
pop edi
xor eax, eax
pop esi
ret 4
loc_66c26b:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
