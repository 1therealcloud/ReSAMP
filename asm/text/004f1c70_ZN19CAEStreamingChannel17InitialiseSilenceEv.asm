.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859150:byte
extern unk_859154:byte
extern unk_859158:byte
extern unk_85915c:byte
public _ZN19CAEStreamingChannel17InitialiseSilenceEv
public loc_4f1d36
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel17InitialiseSilenceEv:
sub esp, 02Ch
mov eax, dword ptr ds:[unk_859150]
mov edx, dword ptr ds:[unk_859154]
push esi
mov dword ptr [esp + 020h], eax
mov eax, dword ptr ds:[unk_859158]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr ds:[unk_85915c]
mov dword ptr [esp + 028h], eax
push 0
lea eax, [ecx + 047h]
lea esi, [ecx + 060090h]
mov dword ptr [esp + 030h], edx
push esi
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [ecx + 4]
lea edx, [esp + 014h]
push edx
mov dword ptr [esp + 020h], 08000h
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 018h], 024h
mov dword ptr [esp + 01Ch], 08008h
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
test eax, eax
jl short loc_4f1d36
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push edi
push 2
push 0
push 0
lea edx, [esp + 014h]
push edx
lea edx, [esp + 01Ch]
push edx
push 0
push 0
push eax
call dword ptr [ecx + 02Ch]
mov ecx, dword ptr [esp + 8]
mov edi, dword ptr [esp + 0Ch]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
push 0
and ecx, 3
rep stosb
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push 0
push edx
mov edx, dword ptr [esp + 018h]
push edx
push eax
call dword ptr [ecx + 04Ch]
mov esi, dword ptr [esi]
mov eax, dword ptr [esi]
push 1
push 0
push 0
push esi
call dword ptr [eax + 030h]
pop edi
loc_4f1d36:
pop esi
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
