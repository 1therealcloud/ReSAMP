.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerTraini:near
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN13CCarGenerator7ProcessEv:near
extern _ZN17CTheCarGenerators14ProcessCounterE:byte
extern _ZN17CTheCarGenerators17CarGeneratorArrayE:byte
extern _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE:byte
extern _ZN7CReplay4ModeE:byte
extern unk_c2b950:byte
public _ZN17CTheCarGenerators7ProcessEv
public loc_6f3f77
public loc_6f3f90
public loc_6f3f9e
public loc_6f3fac
public loc_6f3fbd
.text segment byte public use32 'CODE'
_ZN17CTheCarGenerators7ProcessEv:
push -1
call near ptr _Z15FindPlayerTraini
add esp, 4
test eax, eax
jne short loc_6f3fbd
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne short loc_6f3fbd
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_6f3fbd
mov al, byte ptr ds:[_ZN17CTheCarGenerators14ProcessCounterE]
inc al
cmp al, 4
mov byte ptr ds:[_ZN17CTheCarGenerators14ProcessCounterE], al
jne short loc_6f3f77
xor al, al
mov byte ptr ds:[_ZN17CTheCarGenerators14ProcessCounterE], al
loc_6f3f77:
push esi
movzx esi, al
cmp esi, 01F4h
jge short loc_6f3fac
shl esi, 5
add esi, offset _ZN17CTheCarGenerators17CarGeneratorArrayE
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f3f90:
mov al, byte ptr [esi + 01Dh]
test al, al
je short loc_6f3f9e
mov ecx, esi
call near ptr _ZN13CCarGenerator7ProcessEv
loc_6f3f9e:
add esi, 080h
cmp esi, offset unk_c2b950
jl short loc_6f3f90
loc_6f3fac:
mov al, byte ptr ds:[_ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE]
test al, al
pop esi
jbe short loc_6f3fbd
dec al
mov byte ptr ds:[_ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE], al
loc_6f3fbd:
ret
db 090h,090h
.text ends
end
