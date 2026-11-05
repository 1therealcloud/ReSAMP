.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIgnoringOutOfRangeRg:byte
extern loc_600000:near
extern sub_7d3510:near
public sub_7d60c0
public loc_7d60dd
public loc_7d60e7
public loc_7d60ef
public loc_7d60f2
public loc_7d6104
public loc_7d6146
public loc_7d6154
public loc_7d615e
.text segment byte public use32 'CODE'
sub_7d60c0:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
dec eax
je short loc_7d60e7
dec eax
je short loc_7d60dd
dec eax
jne short loc_7d60f2
mov eax, dword ptr [edi + 070h]
or eax, 0200000h
jmp short loc_7d60ef
loc_7d60dd:
mov eax, dword ptr [edi + 070h]
or eax, 0400000h
jmp short loc_7d60ef
loc_7d60e7:
mov eax, dword ptr [edi + 070h]
or eax, offset loc_600000
loc_7d60ef:
mov dword ptr [edi + 070h], eax
loc_7d60f2:
cmp byte ptr [edi + 0126h], 3
jne short loc_7d6104
mov eax, dword ptr [edi + 070h]
or ah, 010h
mov dword ptr [edi + 070h], eax
loc_7d6104:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
jl short loc_7d6154
mov esi, dword ptr [esp + 018h]
test esi, esi
jl short loc_7d6154
lea eax, [ecx + esi*1]
cmp eax, 0186A0h
jge short loc_7d6146
shl ecx, 0Fh
mov eax, 04F8B588Fh
mul ecx
sub ecx, edx
mov eax, 04F8B588Fh
shr ecx, 1
shl esi, 0Fh
add ecx, edx
mul esi
sub esi, edx
shr esi, 1
add esi, edx
shr ecx, 010h
shr esi, 010h
jmp short loc_7d615e
loc_7d6146:
push offset aIgnoringOutOfRangeRg
push edi
call near ptr sub_7d3510
add esp, 8
loc_7d6154:
mov ecx, 01B38h
mov esi, 05B8Ah
loc_7d615e:
mov edx, 08000h
mov word ptr [edi + 01DAh], cx
sub edx, esi
mov word ptr [edi + 01DCh], si
sub edx, ecx
mov word ptr [edi + 01DEh], dx
pop edi
pop esi
ret
db 090h
.text ends
end
