.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CBug10AppendDataEPvj:near
extern _ZdlPv:near
extern _Znwj:near
extern aD:byte
extern sprintf:near
public _ZN4CBug12SetComponentEj
public loc_508cd0
.text segment byte public use32 'CODE'
_ZN4CBug12SetComponentEj:
sub esp, 0804h
mov eax, dword ptr [esp + 0808h]
push eax
mov dword ptr [esp + 4], ecx
lea ecx, [esp + 8]
push offset aD
push ecx
call near ptr sprintf
lea eax, [esp + 010h]
add esp, 0Ch
lea edx, [eax + 1]
jmp short loc_508cd0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_508cd0:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_508cd0
push ebx
push ebp
push esi
sub eax, edx
mov esi, eax
push edi
lea ebp, [esi + 8]
push ebp
call near ptr _Znwj
mov ebx, eax
mov ecx, esi
mov edx, ecx
shr ecx, 2
mov dword ptr [ebx + 4], esi
mov dword ptr [ebx], 0Eh
lea esi, [esp + 018h]
lea edi, [ebx + 8]
rep movsd
add esp, 4
mov ecx, edx
and ecx, 3
push ebp
rep movsb
mov ecx, dword ptr [esp + 014h]
push ebx
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 0804h
ret 4
db 090h,090h
.text ends
end
