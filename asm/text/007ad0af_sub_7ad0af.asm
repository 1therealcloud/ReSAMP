.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7859fe:near
extern unk_882218:byte
extern unk_c9701c:byte
public sub_7ad0af
.text segment byte public use32 'CODE'
sub_7ad0af:
push esi
push edi
mov esi, ecx
call near ptr sub_7859fe
xor ecx, ecx
mov dword ptr [esi], offset unk_882218
mov dword ptr ds:[unk_c9701c], ecx
or eax, 0FFFFFFFFh
mov dword ptr [esi + 0F4h], eax
mov dword ptr [esi + 094h], ecx
mov dword ptr [esi + 098h], ecx
mov dword ptr [esi + 09Ch], ecx
lea edi, [esi + 0F8h]
stosd
stosd
stosd
pop edi
mov dword ptr [esi + 0A0h], ecx
mov dword ptr [esi + 0A4h], ecx
mov dword ptr [esi + 0A8h], ecx
mov dword ptr [esi + 0B8h], ecx
mov dword ptr [esi + 0BCh], ecx
mov dword ptr [esi + 0C0h], ecx
mov dword ptr [esi + 0C4h], ecx
mov dword ptr [esi + 0C8h], ecx
mov dword ptr [esi + 0108h], ecx
mov dword ptr [esi + 0ECh], ecx
mov eax, esi
pop esi
ret
.text ends
end
