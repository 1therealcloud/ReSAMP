.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781eb6:near
extern unk_87b0d0:byte
public sub_7848a2
.text segment byte public use32 'CODE'
sub_7848a2:
push esi
push edi
push 011h
mov esi, ecx
call near ptr sub_781eb6
xor eax, eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 054h], eax
mov dword ptr [esi + 058h], eax
mov dword ptr [esi], offset unk_87b0d0
push 8
pop ecx
lea edi, [esi + 010h]
rep stosd
lea edi, [esi + 044h]
stosd
stosd
stosd
stosd
pop edi
mov eax, esi
pop esi
ret
.text ends
end
