.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN11CPlaneTrail13RegisterPointE7CVector
public loc_717307
public loc_717330
public loc_717355
public loc_717361
.text segment byte public use32 'CODE'
_ZN11CPlaneTrail13RegisterPointE7CVector:
push ecx
mov eax, dword ptr [ecx + 0C0h]
xor dl, dl
test eax, eax
push esi
je short loc_717330
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esi, eax
cmp esi, 07D0h
jbe short loc_717330
push ebx
push ebp
push edi
mov byte ptr [esp + 013h], 1
lea edx, [ecx + 0B4h]
lea eax, [ecx + 0FCh]
mov edi, 0Fh
loc_717307:
lea esi, [edx - 0Ch]
mov ebx, esi
mov ebp, dword ptr [ebx]
mov dword ptr [edx], ebp
mov ebp, dword ptr [ebx + 4]
mov ebx, dword ptr [ebx + 8]
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], ebx
mov edx, dword ptr [eax - 4]
mov dword ptr [eax], edx
add eax, -4
dec edi
mov edx, esi
jne short loc_717307
mov dl, byte ptr [esp + 013h]
pop edi
pop ebp
pop ebx
loc_717330:
test dl, dl
mov esi, dword ptr [esp + 0Ch]
mov eax, ecx
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [eax + 8], esi
pop esi
jne short loc_717355
mov eax, dword ptr [ecx + 0C0h]
test eax, eax
jne short loc_717361
loc_717355:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 0C0h], edx
loc_717361:
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
