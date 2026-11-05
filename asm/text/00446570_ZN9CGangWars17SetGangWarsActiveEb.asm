.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars10EndGangWarEb:near
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CGangWars18TimeTillNextAttackE:byte
extern _ZN9CTheZones24FillZonesWithGangColoursEb:near
extern __ftol2:near
extern _rand:near
extern unk_858c20:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_8598b4:byte
extern unk_8598b8:byte
public _ZN9CGangWars17SetGangWarsActiveEb
public loc_4465c8
public loc_4465dc
.text segment byte public use32 'CODE'
_ZN9CGangWars17SetGangWarsActiveEb:
mov al, byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE]
push ebx
mov bl, byte ptr [esp + 8]
db 03Ah,0D8h ; cmp bl, al
je short loc_4465dc
test bl, bl
sete al
push eax
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
add esp, 4
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c20]
fmul dword ptr ds:[unk_8598b8]
fadd dword ptr ds:[unk_8598b4]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
jge short loc_4465c8
fadd dword ptr ds:[unk_858c54]
loc_4465c8:
test bl, bl
fstp dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
jne short loc_4465dc
push 0
call near ptr _ZN9CGangWars10EndGangWarEb
add esp, 4
loc_4465dc:
mov byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE], bl
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
