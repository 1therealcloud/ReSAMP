.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e38ae:byte
extern unknown_libname_106:near
public unknown_libname_107
public loc_831664
public loc_83166a
public loc_83166f
public loc_831675
public loc_83167a
public loc_831680
public loc_831686
public loc_83168c
public loc_831692
public loc_8316ae
public loc_8316b3
public loc_8316c9
public loc_8316ce
public loc_8316ea
public loc_8316fa
public loc_83170e
public loc_83171e
public loc_83173e
public loc_831743
public loc_83175d
public loc_831762
public loc_831782
public loc_831796
public loc_8317ae
public loc_8317c2
public loc_8317e2
public loc_8317e7
public loc_831801
public loc_831806
public loc_831826
public loc_83183a
public loc_831852
public loc_831866
public loc_831886
public loc_83188b
public loc_8318a5
public loc_8318aa
public loc_8318ca
public loc_8318de
public loc_8318f6
public loc_83190a
public loc_83192a
public loc_83192f
public loc_831949
public loc_83194e
public loc_83196e
public loc_831982
public loc_83199a
public loc_8319ae
public loc_8319ce
public loc_8319d3
public loc_8319ed
public loc_8319f2
public loc_831a12
public loc_831a26
public loc_831a3e
public loc_831a52
public loc_831a72
public loc_831a77
public loc_831a91
public loc_831a96
public loc_831ab6
public loc_831aca
public loc_831ae2
.text segment byte public use32 'CODE'
unknown_libname_107:
sub esp, 02Ch
and eax, 03Fh
jmp dword ptr [eax*4 + unk_8e38ae]
loc_831664:
fdiv st(0), st(0)
add esp, 02Ch
ret
loc_83166a:
add esp, 02Ch
int 6
loc_83166f:
fdivr st(0), st(0)
add esp, 02Ch
ret
loc_831675:
add esp, 02Ch
int 6
loc_83167a:
fdiv st(0), st(0)
add esp, 02Ch
ret
loc_831680:
fdivp st(0), st(0)
add esp, 02Ch
ret
loc_831686:
fdivr st(0), st(0)
add esp, 02Ch
ret
loc_83168c:
fdivrp st(0), st(0)
add esp, 02Ch
ret
loc_831692:
fstp tbyte ptr [esp + 0Ch]
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fld tbyte ptr [esp + 020h]
fxch st(1)
add esp, 02Ch
ret
loc_8316ae:
add esp, 02Ch
int 6
loc_8316b3:
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fld tbyte ptr [esp + 0Ch]
fxch st(1)
add esp, 02Ch
ret
loc_8316c9:
add esp, 02Ch
int 6
loc_8316ce:
fxch st(1)
fstp tbyte ptr [esp + 0Ch]
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fld tbyte ptr [esp + 020h]
add esp, 02Ch
ret
loc_8316ea:
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
add esp, 02Ch
ret
loc_8316fa:
fstp tbyte ptr [esp + 0Ch]
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fld tbyte ptr [esp + 0Ch]
add esp, 02Ch
ret
loc_83170e:
fstp tbyte ptr [esp + 0Ch]
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
add esp, 02Ch
ret
loc_83171e:
fstp tbyte ptr [esp + 0Ch]
fxch st(1)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(1)
fld tbyte ptr [esp + 020h]
fxch st(2)
add esp, 02Ch
ret
loc_83173e:
add esp, 02Ch
int 6
loc_831743:
fstp tbyte ptr [esp]
fxch st(1)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(1)
fld tbyte ptr [esp + 0Ch]
fxch st(2)
add esp, 02Ch
ret
loc_83175d:
add esp, 02Ch
int 6
loc_831762:
fxch st(2)
fstp tbyte ptr [esp + 0Ch]
fxch st(1)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(1)
fld tbyte ptr [esp + 020h]
add esp, 02Ch
ret
loc_831782:
fstp tbyte ptr [esp]
fxch st(1)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(1)
add esp, 02Ch
ret
loc_831796:
fstp tbyte ptr [esp + 0Ch]
fxch st(1)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(1)
fld tbyte ptr [esp + 0Ch]
add esp, 02Ch
ret
loc_8317ae:
fstp tbyte ptr [esp + 0Ch]
fxch st(1)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(1)
add esp, 02Ch
ret
loc_8317c2:
fstp tbyte ptr [esp + 0Ch]
fxch st(2)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(2)
fld tbyte ptr [esp + 020h]
fxch st(3)
add esp, 02Ch
ret
loc_8317e2:
add esp, 02Ch
int 6
loc_8317e7:
fstp tbyte ptr [esp]
fxch st(2)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(2)
fld tbyte ptr [esp + 0Ch]
fxch st(3)
add esp, 02Ch
ret
loc_831801:
add esp, 02Ch
int 6
loc_831806:
fxch st(3)
fstp tbyte ptr [esp + 0Ch]
fxch st(2)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(2)
fld tbyte ptr [esp + 020h]
add esp, 02Ch
ret
loc_831826:
fstp tbyte ptr [esp]
fxch st(2)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(2)
add esp, 02Ch
ret
loc_83183a:
fstp tbyte ptr [esp + 0Ch]
fxch st(2)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(2)
fld tbyte ptr [esp + 0Ch]
add esp, 02Ch
ret
loc_831852:
fstp tbyte ptr [esp + 0Ch]
fxch st(2)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(2)
add esp, 02Ch
ret
loc_831866:
fstp tbyte ptr [esp + 0Ch]
fxch st(3)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(3)
fld tbyte ptr [esp + 020h]
fxch st(4)
add esp, 02Ch
ret
loc_831886:
add esp, 02Ch
int 6
loc_83188b:
fstp tbyte ptr [esp]
fxch st(3)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(3)
fld tbyte ptr [esp + 0Ch]
fxch st(4)
add esp, 02Ch
ret
loc_8318a5:
add esp, 02Ch
int 6
loc_8318aa:
fxch st(4)
fstp tbyte ptr [esp + 0Ch]
fxch st(3)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(3)
fld tbyte ptr [esp + 020h]
add esp, 02Ch
ret
loc_8318ca:
fstp tbyte ptr [esp]
fxch st(3)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(3)
add esp, 02Ch
ret
loc_8318de:
fstp tbyte ptr [esp + 0Ch]
fxch st(3)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(3)
fld tbyte ptr [esp + 0Ch]
add esp, 02Ch
ret
loc_8318f6:
fstp tbyte ptr [esp + 0Ch]
fxch st(3)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(3)
add esp, 02Ch
ret
loc_83190a:
fstp tbyte ptr [esp + 0Ch]
fxch st(4)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(4)
fld tbyte ptr [esp + 020h]
fxch st(5)
add esp, 02Ch
ret
loc_83192a:
add esp, 02Ch
int 6
loc_83192f:
fstp tbyte ptr [esp]
fxch st(4)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(4)
fld tbyte ptr [esp + 0Ch]
fxch st(5)
add esp, 02Ch
ret
loc_831949:
add esp, 02Ch
int 6
loc_83194e:
fxch st(5)
fstp tbyte ptr [esp + 0Ch]
fxch st(4)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(4)
fld tbyte ptr [esp + 020h]
add esp, 02Ch
ret
loc_83196e:
fstp tbyte ptr [esp]
fxch st(4)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(4)
add esp, 02Ch
ret
loc_831982:
fstp tbyte ptr [esp + 0Ch]
fxch st(4)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(4)
fld tbyte ptr [esp + 0Ch]
add esp, 02Ch
ret
loc_83199a:
fstp tbyte ptr [esp + 0Ch]
fxch st(4)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(4)
add esp, 02Ch
ret
loc_8319ae:
fstp tbyte ptr [esp + 0Ch]
fxch st(5)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(5)
fld tbyte ptr [esp + 020h]
fxch st(6)
add esp, 02Ch
ret
loc_8319ce:
add esp, 02Ch
int 6
loc_8319d3:
fstp tbyte ptr [esp]
fxch st(5)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(5)
fld tbyte ptr [esp + 0Ch]
fxch st(6)
add esp, 02Ch
ret
loc_8319ed:
add esp, 02Ch
int 6
loc_8319f2:
fxch st(6)
fstp tbyte ptr [esp + 0Ch]
fxch st(5)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(5)
fld tbyte ptr [esp + 020h]
add esp, 02Ch
ret
loc_831a12:
fstp tbyte ptr [esp]
fxch st(5)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(5)
add esp, 02Ch
ret
loc_831a26:
fstp tbyte ptr [esp + 0Ch]
fxch st(5)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(5)
fld tbyte ptr [esp + 0Ch]
add esp, 02Ch
ret
loc_831a3e:
fstp tbyte ptr [esp + 0Ch]
fxch st(5)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(5)
add esp, 02Ch
ret
loc_831a52:
fstp tbyte ptr [esp + 0Ch]
fxch st(6)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(6)
fld tbyte ptr [esp + 020h]
fxch st(7)
add esp, 02Ch
ret
loc_831a72:
add esp, 02Ch
int 6
loc_831a77:
fstp tbyte ptr [esp]
fxch st(6)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(6)
fld tbyte ptr [esp + 0Ch]
fxch st(7)
add esp, 02Ch
ret
loc_831a91:
add esp, 02Ch
int 6
loc_831a96:
fxch st(7)
fstp tbyte ptr [esp + 0Ch]
fxch st(6)
fld st(0)
fstp tbyte ptr [esp]
fstp tbyte ptr [esp + 020h]
call near ptr unknown_libname_106
fxch st(6)
fld tbyte ptr [esp + 020h]
add esp, 02Ch
ret
loc_831ab6:
fstp tbyte ptr [esp]
fxch st(6)
fstp tbyte ptr [esp + 0Ch]
call near ptr unknown_libname_106
fxch st(6)
add esp, 02Ch
ret
loc_831aca:
fstp tbyte ptr [esp + 0Ch]
fxch st(6)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(6)
fld tbyte ptr [esp + 0Ch]
add esp, 02Ch
ret
loc_831ae2:
fstp tbyte ptr [esp + 0Ch]
fxch st(6)
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
fxch st(6)
add esp, 02Ch
ret
.text ends
end
