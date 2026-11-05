.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats24FindCriminalRatingNumberEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern __ftol2:near
extern aRatng1:byte
extern aRatng10:byte
extern aRatng11:byte
extern aRatng12:byte
extern aRatng13:byte
extern aRatng14:byte
extern aRatng15:byte
extern aRatng16:byte
extern aRatng17:byte
extern aRatng18:byte
extern aRatng19:byte
extern aRatng2:byte
extern aRatng20:byte
extern aRatng21:byte
extern aRatng22:byte
extern aRatng23:byte
extern aRatng24:byte
extern aRatng25:byte
extern aRatng26:byte
extern aRatng27:byte
extern aRatng28:byte
extern aRatng29:byte
extern aRatng3:byte
extern aRatng30:byte
extern aRatng31:byte
extern aRatng32:byte
extern aRatng33:byte
extern aRatng34:byte
extern aRatng35:byte
extern aRatng36:byte
extern aRatng37:byte
extern aRatng38:byte
extern aRatng39:byte
extern aRatng4:byte
extern aRatng40:byte
extern aRatng41:byte
extern aRatng42:byte
extern aRatng43:byte
extern aRatng44:byte
extern aRatng45:byte
extern aRatng46:byte
extern aRatng47:byte
extern aRatng48:byte
extern aRatng49:byte
extern aRatng5:byte
extern aRatng50:byte
extern aRatng51:byte
extern aRatng52:byte
extern aRatng53:byte
extern aRatng54:byte
extern aRatng55:byte
extern aRatng56:byte
extern aRatng57:byte
extern aRatng6:byte
extern aRatng7:byte
extern aRatng8:byte
extern aRatng9:byte
extern fZero:byte
extern unk_859044:byte
extern unk_863fd0:byte
extern unk_b79034:byte
extern unk_b790c4:byte
extern unk_b7ce54:byte
public _ZN6CStats24FindCriminalRatingStringEv
public loc_55a230
public loc_55a247
public loc_55a25e
public loc_55a275
public loc_55a280
public loc_55a295
public loc_55a2aa
public loc_55a2bf
public loc_55a2d4
public loc_55a2e9
public loc_55a300
public loc_55a317
public loc_55a32e
public loc_55a345
public loc_55a35c
public loc_55a373
public loc_55a38a
public loc_55a3a1
public loc_55a3b8
public loc_55a3cf
public loc_55a3e6
public loc_55a3fd
public loc_55a414
public loc_55a42b
public loc_55a442
public loc_55a459
public loc_55a470
public loc_55a487
public loc_55a49e
public loc_55a4c8
public loc_55a4d3
public loc_55a4ea
public loc_55a501
public loc_55a518
public loc_55a52f
public loc_55a546
public loc_55a55d
public loc_55a574
public loc_55a58b
public loc_55a5a2
public loc_55a5b9
public loc_55a5d0
public loc_55a5e7
public loc_55a5fe
public loc_55a615
public loc_55a62c
public loc_55a643
public loc_55a65a
public loc_55a671
public loc_55a688
public loc_55a69f
public loc_55a6b6
public loc_55a6cd
public loc_55a6e4
public loc_55a6fb
public loc_55a72e
public loc_55a739
public loc_55a769
.text segment byte public use32 'CODE'
_ZN6CStats24FindCriminalRatingStringEv:
call near ptr _ZN6CStats24FindCriminalRatingNumberEv
test eax, eax
jge short loc_55a280
cmp eax, 0FFFFFE0Ch
jle short loc_55a230
push offset aRatng53
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a230:
cmp eax, 0FFFFF830h
jle short loc_55a247
push offset aRatng54
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a247:
cmp eax, 0FFFFF060h
jle short loc_55a25e
push offset aRatng55
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a25e:
cmp eax, 0FFFFE890h
mov ecx, offset TheText
jle short loc_55a275
push offset aRatng56
call near ptr _ZN5CText3GetEPKc
ret
loc_55a275:
push offset aRatng57
call near ptr _ZN5CText3GetEPKc
ret
loc_55a280:
cmp eax, 014h
jge short loc_55a295
push offset aRatng1
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a295:
cmp eax, 032h
jge short loc_55a2aa
push offset aRatng2
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a2aa:
cmp eax, 04Bh
jge short loc_55a2bf
push offset aRatng3
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a2bf:
cmp eax, 064h
jge short loc_55a2d4
push offset aRatng4
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a2d4:
cmp eax, 078h
jge short loc_55a2e9
push offset aRatng5
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a2e9:
cmp eax, 096h
jge short loc_55a300
push offset aRatng6
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a300:
cmp eax, 0C8h
jge short loc_55a317
push offset aRatng7
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a317:
cmp eax, 0F0h
jge short loc_55a32e
push offset aRatng8
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a32e:
cmp eax, 010Eh
jge short loc_55a345
push offset aRatng9
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a345:
cmp eax, 012Ch
jge short loc_55a35c
push offset aRatng10
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a35c:
cmp eax, 014Fh
jge short loc_55a373
push offset aRatng11
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a373:
cmp eax, 0172h
jge short loc_55a38a
push offset aRatng12
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a38a:
cmp eax, 0190h
jge short loc_55a3a1
push offset aRatng13
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a3a1:
cmp eax, 01C2h
jge short loc_55a3b8
push offset aRatng14
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a3b8:
cmp eax, 01F4h
jge short loc_55a3cf
push offset aRatng15
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a3cf:
cmp eax, 0226h
jge short loc_55a3e6
push offset aRatng16
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a3e6:
cmp eax, 0258h
jge short loc_55a3fd
push offset aRatng17
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a3fd:
cmp eax, 0262h
jge short loc_55a414
push offset aRatng18
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a414:
cmp eax, 028Ah
jge short loc_55a42b
push offset aRatng19
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a42b:
cmp eax, 02BCh
jge short loc_55a442
push offset aRatng20
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a442:
cmp eax, 0352h
jge short loc_55a459
push offset aRatng21
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a459:
cmp eax, 03E8h
jge short loc_55a470
push offset aRatng22
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a470:
cmp eax, 03EDh
jge short loc_55a487
push offset aRatng23
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a487:
cmp eax, 047Eh
jge short loc_55a49e
push offset aRatng24
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a49e:
cmp eax, 0514h
jge short loc_55a4d3
fild dword ptr ds:[unk_b79034]
mov ecx, offset TheText
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_55a4c8
push offset aRatng25
call near ptr _ZN5CText3GetEPKc
ret
loc_55a4c8:
push offset aRatng24
call near ptr _ZN5CText3GetEPKc
ret
loc_55a4d3:
cmp eax, 05DCh
jge short loc_55a4ea
push offset aRatng26
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a4ea:
cmp eax, 06A4h
jge short loc_55a501
push offset aRatng27
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a501:
cmp eax, 07D0h
jge short loc_55a518
push offset aRatng28
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a518:
cmp eax, 0834h
jge short loc_55a52f
push offset aRatng29
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a52f:
cmp eax, 08FCh
jge short loc_55a546
push offset aRatng30
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a546:
cmp eax, 09C4h
jge short loc_55a55d
push offset aRatng31
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a55d:
cmp eax, 0ABEh
jge short loc_55a574
push offset aRatng32
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a574:
cmp eax, 0BB8h
jge short loc_55a58b
push offset aRatng33
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a58b:
cmp eax, 0DACh
jge short loc_55a5a2
push offset aRatng34
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a5a2:
cmp eax, 0FA0h
jge short loc_55a5b9
push offset aRatng35
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a5b9:
cmp eax, 01388h
jge short loc_55a5d0
push offset aRatng36
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a5d0:
cmp eax, 01D4Ch
jge short loc_55a5e7
push offset aRatng37
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a5e7:
cmp eax, 02710h
jge short loc_55a5fe
push offset aRatng38
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a5fe:
cmp eax, 04E20h
jge short loc_55a615
push offset aRatng39
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a615:
cmp eax, 07530h
jge short loc_55a62c
push offset aRatng40
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a62c:
cmp eax, 09C40h
jge short loc_55a643
push offset aRatng41
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a643:
cmp eax, 0C350h
jge short loc_55a65a
push offset aRatng42
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a65a:
cmp eax, 0FDE8h
jge short loc_55a671
push offset aRatng43
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a671:
cmp eax, 013880h
jge short loc_55a688
push offset aRatng44
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a688:
cmp eax, 0186A0h
jge short loc_55a69f
push offset aRatng45
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a69f:
cmp eax, 0249F0h
jge short loc_55a6b6
push offset aRatng46
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a6b6:
cmp eax, 030D40h
jge short loc_55a6cd
push offset aRatng47
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a6cd:
cmp eax, 0493E0h
jge short loc_55a6e4
push offset aRatng48
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a6e4:
cmp eax, 05B8D8h
jge short loc_55a6fb
push offset aRatng49
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a6fb:
cmp eax, 07A120h
jge short loc_55a739
fild dword ptr ds:[unk_b790c4]
fmul dword ptr ds:[unk_863fd0]
fmul dword ptr ds:[unk_859044]
call near ptr __ftol2
cmp eax, 0Ah
mov ecx, offset TheText
jle short loc_55a72e
push offset aRatng50
call near ptr _ZN5CText3GetEPKc
ret
loc_55a72e:
push offset aRatng49
call near ptr _ZN5CText3GetEPKc
ret
loc_55a739:
cmp eax, 0F4240h
jl short loc_55a769
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
cmp dword ptr [eax + unk_b7ce54], 0989680h
jle short loc_55a769
push offset aRatng52
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
loc_55a769:
push offset aRatng51
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
