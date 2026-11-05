.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel20SetOriginalFrequencyEj:near
extern _ZN19CAEStreamingChannel17InitialiseSilenceEv:near
extern __imp__CoInitialize@4:byte
extern unk_859150:byte
extern unk_859154:byte
extern unk_859158:byte
extern unk_85915c:byte
public _ZN19CAEStreamingChannel10InitialiseEv
public loc_4f23b5
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel10InitialiseEv:
sub esp, 024h
push ebx
push esi
push edi
xor ebx, ebx
push ebx
mov esi, ecx
call dword ptr ds:[__imp__CoInitialize@4]
mov edx, dword ptr ds:[unk_859154]
xor eax, eax
mov ecx, 9
lea edi, [esp + 0Ch]
rep stosd
mov ecx, dword ptr ds:[unk_859150]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr ds:[unk_85915c]
mov dword ptr [esp + 02Ch], edx
push ebx
lea edx, [esi + 8]
push edx
lea eax, [esi + 047h]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr ds:[unk_859158]
mov dword ptr [esp + 024h], eax
mov word ptr [eax], 1
mov eax, dword ptr [esi + 4]
lea edx, [esp + 014h]
push edx
mov dword ptr [esp + 018h], 024h
mov dword ptr [esp + 020h], 0C0000h
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 01Ch], 0182A8h
mov word ptr [esi + 057h], bx
mov word ptr [esi + 049h], 2
mov word ptr [esi + 055h], 010h
mov dword ptr [esi + 04Bh], 0BB80h
mov dword ptr [esi + 04Fh], 02EE00h
mov word ptr [esi + 053h], 4
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
test eax, eax
jl short loc_4f23b5
xor eax, eax
mov ax, word ptr [esi + 04Bh]
mov bl, 1
mov ecx, esi
mov byte ptr [esi + 060h], bl
push eax
call near ptr _ZN15CAEAudioChannel20SetOriginalFrequencyEj
lea ecx, [esi + 06Ch]
mov dword ptr [esi + 068h], ecx
mov byte ptr [esi + 044h], bl
loc_4f23b5:
mov ecx, esi
call near ptr _ZN19CAEStreamingChannel17InitialiseSilenceEv
pop edi
pop esi
mov al, bl
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
