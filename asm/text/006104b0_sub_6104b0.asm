.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CTheZones22TotalNumberOfZoneInfosE:byte
extern _rand:near
extern unk_858c7c:byte
extern unk_8d24f0:byte
extern unk_ba1dfa:byte
public sub_6104b0
public loc_6104f6
public loc_610505
public loc_610513
public loc_61053e
public loc_610550
public loc_610551
.text segment byte public use32 'CODE'
sub_6104b0:
push ecx
mov al, byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE]
test al, al
je near ptr loc_610551
mov eax, 045E7B273h
mul dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
mov ecx, edx
mov eax, 045E7B273h
mul dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr ecx, 0Eh
shr edx, 0Eh
cmp edx, ecx
je short loc_610551
push ebp
xor ebp, ebp
cmp word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE], bp
jbe short loc_610550
push ebx
push esi
push edi
mov esi, offset unk_ba1dfa
mov bl, 0Ah
loc_6104f6:
cmp byte ptr [esi - 9], bl
ja short loc_610505
cmp byte ptr [esi - 0Ah], bl
ja short loc_610505
cmp byte ptr [esi - 8], bl
jbe short loc_61053e
loc_610505:
mov al, byte ptr [esi]
cmp al, 0Eh
movzx edi, al
jb short loc_610513
mov edi, 0Eh
loc_610513:
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr [edi*4 + unk_8d24f0]
fnstsw ax
test ah, 5
jp short loc_61053e
mov al, byte ptr [esi]
cmp al, 0Fh
jae short loc_61053e
inc al
mov byte ptr [esi], al
loc_61053e:
movzx edx, word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE]
inc ebp
add esi, 011h
cmp ebp, edx
jl short loc_6104f6
pop edi
pop esi
pop ebx
loc_610550:
pop ebp
loc_610551:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
