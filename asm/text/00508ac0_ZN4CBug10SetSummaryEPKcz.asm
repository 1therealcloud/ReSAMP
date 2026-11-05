.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CBug10AppendDataEPvj:near
extern _ZdlPv:near
extern _Znwj:near
extern _vsprintf:near
public _ZN4CBug10SetSummaryEPKcz
public loc_508ae7
.text segment byte public use32 'CODE'
_ZN4CBug10SetSummaryEPKcz:
mov ecx, dword ptr [esp + 8]
sub esp, 0800h
lea eax, [esp + 080Ch]
push eax
push ecx
lea edx, [esp + 8]
push edx
call near ptr _vsprintf
lea eax, [esp + 0Ch]
add esp, 0Ch
lea edx, [eax + 1]
loc_508ae7:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_508ae7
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
mov eax, ecx
shr ecx, 2
mov dword ptr [ebx + 4], esi
mov dword ptr [ebx], 9
lea esi, [esp + 014h]
lea edi, [ebx + 8]
rep movsd
add esp, 4
mov ecx, eax
and ecx, 3
push ebp
rep movsb
mov ecx, dword ptr [esp + 0818h]
push ebx
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 0800h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
