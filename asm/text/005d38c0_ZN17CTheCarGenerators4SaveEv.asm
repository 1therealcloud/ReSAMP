.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTheCarGenerators14ProcessCounterE:byte
extern _ZN17CTheCarGenerators17CarGeneratorArrayE:byte
extern _ZN17CTheCarGenerators21m_SpecialPlateHandlerE:byte
extern _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE:byte
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern unk_c279d8:byte
extern unk_c27aec:byte
extern unk_c27aed:byte
public _ZN17CTheCarGenerators4SaveEv
public loc_5d38d8
public loc_5d38e5
public loc_5d3920
public loc_5d3963
public loc_5d3984
.text segment byte public use32 'CODE'
_ZN17CTheCarGenerators4SaveEv:
sub esp, 8
xor edx, edx
mov ecx, 01F4h
mov dword ptr [esp + 4], edx
mov eax, offset unk_c27aed
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
push ebx
loc_5d38d8:
mov bl, byte ptr [eax - 1]
test bl, bl
jne short loc_5d38e5
cmp byte ptr [eax], 0
je short loc_5d38e5
inc edx
loc_5d38e5:
add eax, 020h
dec ecx
jne short loc_5d38d8
lea eax, [esp + 8]
push 4
push eax
mov dword ptr [esp + 010h], edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN17CTheCarGenerators14ProcessCounterE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 018h
xor ecx, ecx
mov dword ptr [esp + 4], ecx
pop ebx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d3920:
movzx eax, cx
shl eax, 5
mov dl, byte ptr [eax + unk_c27aec]
test dl, dl
jne short loc_5d3963
mov dl, byte ptr [eax + unk_c27aed]
test dl, dl
je short loc_5d3963
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push 2
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
movzx edx, word ptr [esp + 8]
shl edx, 5
add edx, offset _ZN17CTheCarGenerators17CarGeneratorArrayE
push 020h
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov ecx, dword ptr [esp + 010h]
add esp, 010h
loc_5d3963:
inc ecx
cmp cx, 01F4h
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
jb short loc_5d3920
push 4
push offset _ZN17CTheCarGenerators21m_SpecialPlateHandlerE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
xor eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
loc_5d3984:
movzx eax, ax
shl eax, 4
add eax, offset unk_c279d8
push 010h
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr [esp + 8]
add esp, 8
inc eax
db 066h,03Dh,0Fh,00h ; cmp ax, 0xf
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jb short loc_5d3984
mov al, 1
add esp, 8
ret
db 090h
.text ends
end
