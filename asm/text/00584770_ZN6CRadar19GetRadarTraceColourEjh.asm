.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN11CHudColours12GetIntColourEh:near
public _ZN6CRadar19GetRadarTraceColourEjh
public loc_584784
public loc_584791
public loc_584799
public loc_5847a1
public loc_5847b6
public loc_5847be
public loc_5847d3
public loc_5847e8
public loc_5847f0
public loc_584805
public loc_584816
public loc_58481e
public loc_584823
public loc_58482a
public loc_58482c
.text segment byte public use32 'CODE'
_ZN6CRadar19GetRadarTraceColourEjh:
mov eax, dword ptr [esp + 4]
cmp eax, 8
db 0Fh,087h,0ADh,00h,00h,00h ; ja 0x58482a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x58482c]
dd offset loc_58482c
loc_584784:
mov al, byte ptr [esp + 8]
test al, al
mov ecx, offset HudColour
je short loc_584799
loc_584791:
push 0
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_584799:
push 9
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_5847a1:
mov al, byte ptr [esp + 8]
test al, al
mov ecx, offset HudColour
je short loc_5847b6
push 1
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_5847b6:
push 0Ah
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_5847be:
mov al, byte ptr [esp + 8]
test al, al
mov ecx, offset HudColour
je short loc_584816
push 3
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_5847d3:
mov al, byte ptr [esp + 8]
test al, al
mov ecx, offset HudColour
je short loc_5847e8
push 4
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_5847e8:
push 8
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_5847f0:
mov al, byte ptr [esp + 8]
test al, al
mov ecx, offset HudColour
jne short loc_584823
push 6
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_584805:
mov al, byte ptr [esp + 0Ch]
test al, al
mov ecx, offset HudColour
je near ptr loc_584791
loc_584816:
push 0Dh
call near ptr _ZN11CHudColours12GetIntColourEh
ret
loc_58481e:
mov ecx, offset HudColour
loc_584823:
push 0Bh
call near ptr _ZN11CHudColours12GetIntColourEh
loc_58482a:
ret
nop
loc_58482c:
dd offset loc_584784
dd offset loc_5847a1
dd offset loc_5847be
dd offset loc_5847d3
dd offset loc_5847f0
dd offset loc_584784
dd offset loc_5847be
dd offset loc_584805
dd offset loc_58481e
.text ends
end
