.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CBug8SetFieldEiPvj:near
extern _ZdlPv:near
extern _Znwj:near
public _ZN4CBug10BeginFieldEPKcS1_
public loc_508d44
public loc_508d55
.text segment byte public use32 'CODE'
_ZN4CBug10BeginFieldEPKcS1_:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov ebp, esi
mov dword ptr [esp + 010h], ecx
push edi
lea ecx, [ebp + 1]
loc_508d44:
mov al, byte ptr [ebp]
inc ebp
test al, al
jne short loc_508d44
mov eax, dword ptr [esp + 020h]
sub ebp, ecx
lea ecx, [eax + 1]
loc_508d55:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_508d55
sub eax, ecx
mov dword ptr [esp + 01Ch], eax
lea eax, [eax + ebp*1 + 8]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov dword ptr [ebx], ebp
mov ecx, ebp
mov eax, ecx
shr ecx, 2
lea edi, [ebx + 4]
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 014h]
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 024h]
mov dword ptr [ebx + ebp*1 + 4], ecx
mov edx, ecx
shr ecx, 2
lea edi, [ebx + ebp*1 + 8]
rep movsd
add esp, 4
mov ecx, edx
push eax
and ecx, 3
push ebx
rep movsb
mov ecx, dword ptr [esp + 01Ch]
push 011h
call near ptr _ZN4CBug8SetFieldEiPvj
push ebx
call near ptr _ZdlPv
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 8
db 090h,090h,090h,090h
.text ends
end
