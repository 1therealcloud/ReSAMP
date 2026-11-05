.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBelly:byte
extern aBip01LClavicle:byte
extern aBip01RClavicle:byte
extern aHead_0:byte
extern aJaw:byte
extern aLBreast:byte
extern aLBrow:byte
extern aLCalf:byte
extern aLFinger01:byte
extern aLFingers:byte
extern aLFoot:byte
extern aLForearm:byte
extern aLHand:byte
extern aLThigh:byte
extern aLToe:byte
extern aLUpperarm:byte
extern aNeck:byte
extern aPelvis:byte
extern aRBreast:byte
extern aRBrow:byte
extern aRCalf:byte
extern aRFinger01:byte
extern aRFingers:byte
extern aRFoot:byte
extern aRForearm:byte
extern aRHand:byte
extern aRThigh:byte
extern aRToe:byte
extern aRUpperarm:byte
extern aRoot:byte
extern aSpine:byte
extern aSpine1:byte
public sub_4d56f0
public loc_4d571c
public loc_4d5722
public loc_4d5728
public loc_4d572e
public loc_4d5734
public loc_4d573a
public loc_4d5740
public loc_4d5746
public loc_4d574c
public loc_4d5752
public loc_4d5758
public loc_4d575e
public loc_4d5764
public loc_4d576a
public loc_4d5770
public loc_4d5776
public loc_4d577c
public loc_4d5782
public loc_4d5788
public loc_4d578e
public loc_4d5794
public loc_4d579a
public loc_4d57a0
public loc_4d57a6
public loc_4d57ac
public loc_4d57b2
public loc_4d57b8
public loc_4d57be
public loc_4d57c4
public loc_4d57ca
public loc_4d57d0
public loc_4d57da
public loc_4d57dd
public loc_4d57e3
public loc_4d57ec
public loc_4d5864
.text segment byte public use32 'CODE'
sub_4d56f0:
mov eax, dword ptr [esp + 4]
cmp eax, 0C9h
db 0Fh,08Fh,0D1h,00h,00h,00h ; jg 0x4d57d0
db 0Fh,084h,0C5h,00h,00h,00h ; je 0x4d57ca
cmp eax, 036h
db 0Fh,087h,0CCh,00h,00h,00h ; ja 0x4d57da
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4d5864]
dd offset loc_4d5864
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4d57ec]
dd offset loc_4d57ec
loc_4d571c:
mov eax, offset aHead_0
ret
loc_4d5722:
mov eax, offset aNeck
ret
loc_4d5728:
mov eax, offset aSpine1
ret
loc_4d572e:
mov eax, offset aSpine
ret
loc_4d5734:
mov eax, offset aPelvis
ret
loc_4d573a:
mov eax, offset aRoot
ret
loc_4d5740:
mov eax, offset aLBrow
ret
loc_4d5746:
mov eax, offset aRBrow
ret
loc_4d574c:
mov eax, offset aJaw
ret
loc_4d5752:
mov eax, offset aBip01RClavicle
ret
loc_4d5758:
mov eax, offset aRUpperarm
ret
loc_4d575e:
mov eax, offset aRForearm
ret
loc_4d5764:
mov eax, offset aRHand
ret
loc_4d576a:
mov eax, offset aRFingers
ret
loc_4d5770:
mov eax, offset aRFinger01
ret
loc_4d5776:
mov eax, offset aBip01LClavicle
ret
loc_4d577c:
mov eax, offset aLUpperarm
ret
loc_4d5782:
mov eax, offset aLForearm
ret
loc_4d5788:
mov eax, offset aLHand
ret
loc_4d578e:
mov eax, offset aLFingers
ret
loc_4d5794:
mov eax, offset aLFinger01
ret
loc_4d579a:
mov eax, offset aLThigh
ret
loc_4d57a0:
mov eax, offset aLCalf
ret
loc_4d57a6:
mov eax, offset aLFoot
ret
loc_4d57ac:
mov eax, offset aLToe
ret
loc_4d57b2:
mov eax, offset aRThigh
ret
loc_4d57b8:
mov eax, offset aRCalf
ret
loc_4d57be:
mov eax, offset aRFoot
ret
loc_4d57c4:
mov eax, offset aRToe
ret
loc_4d57ca:
mov eax, offset aBelly
ret
loc_4d57d0:
sub eax, 012Dh
je short loc_4d57e3
dec eax
je short loc_4d57dd
loc_4d57da:
xor eax, eax
ret
loc_4d57dd:
mov eax, offset aLBreast
ret
loc_4d57e3:
mov eax, offset aRBreast
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d57ec:
dd offset loc_4d573a
dd offset loc_4d5734
dd offset loc_4d572e
dd offset loc_4d5728
dd offset loc_4d5722
dd offset loc_4d571c
dd offset loc_4d5740
dd offset loc_4d5746
dd offset loc_4d574c
dd offset loc_4d5752
dd offset loc_4d5758
dd offset loc_4d575e
dd offset loc_4d5764
dd offset loc_4d576a
dd offset loc_4d5770
dd offset loc_4d5776
dd offset loc_4d577c
dd offset loc_4d5782
dd offset loc_4d5788
dd offset loc_4d578e
dd offset loc_4d5794
dd offset loc_4d579a
dd offset loc_4d57a0
dd offset loc_4d57a6
dd offset loc_4d57ac
dd offset loc_4d57b2
dd offset loc_4d57b8
dd offset loc_4d57be
dd offset loc_4d57c4
dd offset loc_4d57da
loc_4d5864:
db 00h,01h,02h,03h,04h,05h,06h,07h,08h,01Dh,01Dh,01Dh,01Dh,01Dh,01Dh,01Dh
db 01Dh,01Dh,01Dh,01Dh,01Dh,09h,0Ah,0Bh,0Ch,0Dh,0Eh,01Dh,01Dh,01Dh,01Dh,0Fh
db 010h,011h,012h,013h,014h,01Dh,01Dh,01Dh,01Dh,015h,016h,017h,018h,01Dh,01Dh,01Dh
db 01Dh,01Dh,01Dh,019h,01Ah,01Bh,01Ch,090h,090h,090h,090h,090h
.text ends
end
